# Multi-Device-Ladestation "Stecksystem" (v6.5, parametrisch)

Ladestation für **3 Smartphones (6")**, **2 Powerbanks** und **1 Tablet (10")** –
alle Geräte in Hüllen, quer auf der langen Kante stehend, Display nach vorn,
hintereinander in schmalen Fächern und nach hinten gelehnt (wie Teller in einem
Abtropfgestell). Grundfläche nur **210 × 145 mm**. Für **Bambu Lab P1S / X1C**.
Optional kommen **drei Uhrenhalter mit Ladeadapter-Aufnahme** (Galaxy Watch 7,
Withings ScanWatch, Xplora Kidzi) statt eines Fins dazu; die Uhr wird mit
**geschlossenem Band von oben über eine handgelenkähnliche Säule** gelegt (Band um
die Säule), der Ladeadapter sitzt vorn in einer offenen U-Aufnahme, die Uhr
liegt seitlich mit dem Display nach vorn.

**Jedes Teil wird einzeln und flach gedruckt und nur zusammengesteckt** – kein
Standardteil ist höher als 16 mm, kein Druck dauert länger als wenige Stunden,
und es werden keine Schrauben, kein Kleber und keine losen Stifte gebraucht
(die drei optionalen Uhrenhalter werden aufrecht gedruckt, Druckhöhe 99,9 mm,
mit Brim). Gerundet sind nur die Kanten, die im zusammengebauten Zustand
**außen** liegen; alle Kanten in den Steckverbindungen bleiben scharf und
liegen dort voll an.

**Neu in v6.5:** **Geschlossene Zapfen-Taschen an allen Wänden.** Wie bisher nur an den vier Netzteil-Wänden haben jetzt **alle sieben Wände** an ihrer Oberkante **geschlossene Taschen** für die Zapfen der Wand bzw. der Rack-Platte darüber: Die Zapfen aller Wände sind nur noch **`deck_tenon_w` breit** (Standard **3 mm**; `max(1,2; min(3; wall − 1,6))`) und mittig in der Wanddicke, die Taschen **`deck_pocket_w` breit** (3,1 mm) und ebenfalls mittig (bei `wall = 5` bleiben 0,95 mm Wand je Seite, bei `wall = 3` 0,75 mm). Auch die **Löcher der Platte** und die **acht blinden Taschen der Bodenplatte** sind nur noch 3,1 mm breit und mittig; die Rack-Platte behält ihre schmalen Zapfen. Die Wände bleiben an Außen- und Innenfläche geschlossen (nur nach oben offen). **Volumina:** Bodenplatte 117,4 → **118,5 cm³**, Platte 49,8 → **50,4 cm³**, Rückwand Kasten 60,6 → **60,5 cm³**, Kasten-Seitenwände je 49,0 → **48,9 cm³**, Netzteil-Wände vorn/hinten 34,2 → **34,0 cm³**, links 23,9 → **23,7 cm³**, rechts (Kabel) 23,5 → **23,2 cm³**; **Standard** 877,8 → **878,3 cm³** (26 Teile; ungerundet 878,26 cm³), mit Uhrenhaltern 1121,3 → **1121,8 cm³** (ungerundet 1121,79 cm³). Der Test `pocket_closed` prüft jetzt **alle sechs Wandtypen** an beiden Wandflächen (Schubladen-Kasten hinten/links/rechts und Netzteil vorn/hinten, links, rechts mit Kabel); alle **29 Tests** und Varianten (`wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`, `n_slots = 8, watch_row = 9`) bestanden, außerdem OpenSCAD 2021.01. **20 STL-Dateien**, **11 Platten**, Gesamtprojekt `smartphone-organizer_v6.5.3mf` mit **12 3MF-Dateien**.

**Neu in v6.4:** **Uhrenhalter für geschlossene Bänder – Band um die Säule, Puck vorn.** Die drei Uhrenhalter sind jetzt **handgelenkähnliche Säulen** (52 × 32 mm, Eckenradius 4 mm, umlaufend rund 161 mm), um die die Uhr mit **geschlossenem Band von oben** gelegt wird – das Band umschließt die Säule wie ein Handgelenk, die Uhr muss nicht mehr geöffnet werden. Der Ladeadapter sitzt in einer **nach vorn und oben offenen U-Aufnahme** in der Vorderfläche (Adapter von oben einsetzbar, Kabel läuft oben heraus); die Uhr liegt **seitlich** (12-6 waagerecht) mit der Rückseite auf dem Puck, das Display zeigt nach vorn. Die Säule ist um 5° nach hinten geneigt (der Puck zeigt leicht nach oben und liegt auf dem Taschenboden), der Auslauf führt in 21 mm Höhe von 10 × 12 auf 52 × 32 mm; `watch_h = 70` mm Puck-Mitte über dem Deck, Säulenoberkante 97 mm über dem Deck, **Druckhöhe 99,9 mm**. Die Säule ist innen hohl (3,5 mm Wand, Kammer nach oben offen) und lässt sich aufrecht **ohne Stützen** drucken. Die bisherigen Parameter `watch_tilt` und `watch_cable` entfallen; `watch_h`, `watch_fit` und `watch_row` bleiben. **Uhrenhalter** Galaxy 30,7 → **81,2 cm³**, Withings 30,3 → **75,3 cm³**, Xplora 33,0 → **87,0 cm³** (zusammen 93,9 → **243,5 cm³**, ungerundet 243,53 cm³); **Gesamtvolumen Standard** unverändert **877,8 cm³** (26 Teile; ungerundet 877,9 cm³), mit Uhrenhaltern 971,8 → **1121,3 cm³** (Summe der gerundeten Einzelvolumina; ungerundet 877,88 + 243,53 = 1121,41 cm³). Die Tests `watch_fit`, `watch_cases`, `watch_rack`, `watch_foot` (0,6 cm³), `watch_fins`, `watch_side_by_side` und `fin_free` prüfen die neue Geometrie; alle **29 Tests** und Varianten bestanden. **20 STL-Dateien**, **11 Platten**, Gesamtprojekt `smartphone-organizer_v6.4.3mf` mit **12 3MF-Dateien**.

**Neu in v6.3:** **Durchgehende Rillen in der Rack-Platte - Fins frei platzierbar.** Die schmalen Rillen der oberen Rillenschicht laufen jetzt **in 5 Spalten mit je 3 Rillen nebeneinander (15 Rillen, je 2,1 mm breit, 3 mm tief) durchgehend von vorn nach hinten** - von der Vorderkante der ersten Fin-Reihe bei y = 3 mm (Standard-`rim_w`) bis zum Ende des hintersten Fussstreifens bei 157,4 mm, ohne Unterbrechung nach drei Rillen. Die Fins und Uhrenhalter haben passend **drei durchgehende schmale Rippen je Spalte** (2 mm breit, 12 mm lang in y, 2,9 mm hoch, mit `fin_rib_embed = 0,2` in der Fussplatte verankert) und eine **Fussplatte 10 × 12 × 1,2 mm**, die auf dem Deck aufliegt: Jeder Fin und jeder Uhrenhalter lässt sich entlang der Rillen an jede beliebige y-Position stecken, der Abstand zwischen den Fins ist frei wählbar (Reibungssitz mit `fit = 0.1`). Die Vorschau zeigt Fin- und Uhrenhalter-Reihen weiter an den bisherigen Standardpositionen (`fyr(i)`), die Uhrenhalter in den Spalten 1, 3 und 5. **Rack-Platte** 159,7 → **152,7 cm³**, **Fin** 14,3 → **14,5 cm³**, **Fin hinten** 23,8 → **24,0 cm³**, **Uhrenhalter** 30,7/30,2/32,9 → **30,7/30,3/33,0 cm³**; **Gesamtvolumen Standard** 883,4 → **877,8 cm³** (26 Teile; ungerundet 877,9 cm³), mit Uhrenhaltern 977,2 → **971,8 cm³** (ungerundet 971,8 cm³; Uhrenhalter zusammen 93,9 cm³). Neuer Test `fin_free` (Fin und Uhrenhalter an frei gewählter y-Position); alle **29 Tests** und Varianten bestanden. **20 STL-Dateien**, **11 Platten**, Gesamtprojekt `smartphone-organizer_v6.3.3mf` mit **12 3MF-Dateien**.

**Neu in v6.2:** **Uhrenhalter 45° geneigt, Rillenraster auf zweischichtiger Rack-Platte, geschlossene Taschen für die Rack-Zapfen, engerer Kabelhalter.** Die drei Uhrenhalter stehen nicht mehr senkrecht: Ihre runde Auflage (Ø 50 mm) ist um **45° nach vorn geneigt** (`watch_tilt = 45`), sodass das Display beim Laden schräg nach vorn/oben zeigt und ablesbar bleibt. Die Auflage-Mitte liegt weiterhin 70 mm über der Deck-Oberseite; der Fuss ist jetzt eine **Spalte des Rillenrasters** (10 × 12 mm Grundfläche: drei schmale Rippen 2 × 2,9 mm plus 1,2 mm Fussplatte auf dem Deck), darüber 45°-Auslauf auf 18 × 18 mm und Säule; die Säule endet an der 45°-Unterseite der geneigten Scheibe (ohne Stützen druckbar, Druckhöhe 89,8 mm, Brim empfohlen). Der **Galaxy-Watch-7-Adapter ist rund** (Samsung EP-OR900, Ø 29,3 × 6,8 mm; runde Tasche Ø 29,7 mm), Withings bleibt rund (Ø 35 mm), Xplora rechteckig. **Rack-Platte (Deckel) zweischichtig:** unten eine **Wabenschicht** (3 mm, volle Fläche, unter Fussflächen und Zapfen massiv; offene Waben von unten, oben durch die Rillenschicht geschlossen), darüber eine **Rillenschicht** (3 mm) – zusammen **6 mm** statt 3 mm. Statt der quadratischen Füße/Schlitze hat jede Fin-Reihe jetzt **5 Spalten nebeneinander und je 3 schmale Rillen hintereinander** (Rillen 10,1 × 2,1 mm, 3 mm tief; Rippen 10 × 2 mm, 2,9 mm hoch); die Fins haben passende schmale Rippen mit einer **Fussplatte 10 × 12 × 1,2 mm**, die auf dem Deck aufliegt (die Uhrhalter nutzen je eine Spalte). Die Rack-Platte ist durch den 12 mm tiefen Fussstreifen **160,4 mm** tief (15,4 mm über die Grundfläche; Fin-Blätter enden weiter bei 148,3 mm): Rack-Platte 82,7 → **159,7 cm³**, Fin hinten 23,7 → 23,8 cm³, Gesamtvolumen Standard 805,8 → **883,4 cm³** (26 Teile; ungerundet 883,7 cm³). Die drei Uhrenhalter wiegen zusammen nur noch **93,8 cm³** (Galaxy 30,7, Withings 30,2, Xplora 32,9; mit ihnen 977,2 cm³). **Geschlossene Taschen an den Netzteil-Wänden:** Die acht Zapfen der Rack-Platte sind jetzt nur noch **3 mm breit** (`deck_tenon_w`; bei `wall` unter 5 mm entsprechend schmaler) und stecken in **geschlossenen Taschen** (10,1 × 3,1 × 3,3 mm) an der Oberkante aller vier Netzteil-Wände, die die Zapfen von allen vier Seiten umfassen (nur nach oben offen; bei `wall = 5` bleiben 0,95 mm Wand je Seite). **Kabelhalter enger:** `holder_d` 4,6 → **4,4 mm** (Öffnung 4,0 mm); der Ring wiegt 88,5 statt 90,2 mm³. **20 STL-Dateien**, **11 Platten** (Platte 11: drei Uhrenhalter, 89,8 mm hoch), Gesamtprojekt `smartphone-organizer_v6.2.3mf` mit **12 3MF-Dateien**. Neuer Test `pocket_closed` (Taschen haben an beiden Wandflächen Material); die Uhrenhalter-Tests prüfen die geneigte Geometrie; alle **28 Tests** und Varianten bestanden.

**Neu in v6.1:** **Drei optionale Uhrenhalter mit Ladeadapter-Aufnahme.** Je ein Druckteil für **Galaxy Watch 7 BT** (Samsung-Ladeadapter EP-OR900), **Withings ScanWatch** (runder Lade-Puck) und **Xplora Kidzi** (Magnet-Pogo-Ladekabel). Jeder Halter hat **einen quadratischen Fuß** (10 × 10 × 3 mm, wie ein Fin-Fuß) und steckt in einem der fünf quadratischen Schlitze **einer Fin-Reihe**; drei Halter stehen nebeneinander in den Schlitzen 1, 3 und 5 (Abstand 70 mm) **statt des Fins**. Oben trägt jeder Halter eine runde Auflage (Ø 50 mm, 70 mm über der Rack-Platte) mit einer **Tasche für den Standard-Ladeadapter**: Der Adapter wird von oben eingesetzt, steht 0,4 mm über der Auflage und bleibt im Halter; das Ladekabel tritt nach hinten durch einen offenen Kabelschlitz aus und wird im Ring geklemmt. Die Uhr wird flach auf den Adapter gelegt (Rückseite auf dem Adapter, Display oben). Die Halter sind massiv und werden aufrecht auf dem Fuß gedruckt (Fuß 10 × 10 mm, 45°-Auslauf auf 18 × 18 mm, Säule, 45°-Kegel zur Auflage – ohne Stützen, mit Brim empfohlen). Um die Halterreihe müssen **zwei Fächer davor und zwei dahinter leer** bleiben (`slot = "none"`, am Rand entsprechend weniger), sonst stößt die Auflage an Fins oder Geräte; Beispiel: `n_slots = 8`, `watch_row = 9` (Fächer 1–6 wie Standard, Fächer 7–8 leer). Die Rack-Platte ist jetzt **155,4 mm** tief (10,4 mm statt 3,3 mm hinter der Grundfläche), damit auch der hinterste Fin-Fuß bzw. Uhrenhalter-Fuß auf der Platte aufliegt: Rack-Platte 79,3 → **82,7 cm³**, Gesamtvolumen 802,4 → **805,8 cm³** (26 Standardteile). Dazu kommen die drei optionalen Uhrenhalter (Galaxy 43,1, Withings 44,0, Xplora 46,2 = **133,3 cm³**). **20 STL-Dateien**, **11 Platten** (Platte 11: die drei Uhrenhalter), Gesamtprojekt mit **12 3MF-Dateien**. Neue Tests `watch_fit`, `watch_cases`, `watch_rack`, `watch_foot`, `watch_fins`, `watch_side_by_side`.

**Neu in v6.0:** **Neues Stecksystem – Zapfen unten, Taschen oben, Platten mit Löchern.** Die Wände jedes Kastens haben jetzt **Zapfen an der Unterkante** und **Taschen an der Oberkante** (vorher war es umgekehrt). Die unterste Platte des Stapels ist die **Bodenplatte** (7 mm dick): Sie hat **keine Zapfen, nur acht blinde Taschen** von der Oberseite, in die die Zapfen des Schubladen-Kastens stecken. Die **Platte** darüber (Deckel der Schubladen-Ebene, zugleich Boden des Netzteil-Fachs) ist ein flaches Blatt mit **acht durchgehenden Löchern**: Die Zapfen der Wände darunter ragen durch die Löcher hindurch und greifen in die Taschen an der Unterseite der Netzteil-Wände – die Zapfen der Netzteil-Wände stecken also durch die Platte in den Taschen der Schubladen-Wände. Auf den Netzteil-Kasten kommt die **Rack-Platte**; sie ist immer ganz oben und hat deshalb **acht Zapfen an der Unterseite**, die in die Taschen der Netzteil-Wände greifen. Die Verbindung sitzt als **Reibungssitz** (0,1 mm Luft je Seite, `fit_tenon`): Die Zapfen lassen sich nicht von selbst rausrutschen, die Ebenen lassen sich aber ohne Werkzeug trennen. Führungsnuten, Federn und Eckblöcke entfallen – die Platten sind glatt. **Netzteil-Kasten:** Die vier Netzteil-Wände haben eine **dritte Wabenreihe** (Wandhöhe 45 statt 40 mm, Innenhöhe des Netzteil-Fachs 45 mm). Die USB-Löcher sind kleiner (nur ein USB-C-Stecker muss durchpassen: **14 × 8 mm**, liegend), das Loch für das Netzkabel hat die frühere Größe der USB-Löcher (**21 × 11 mm**); die Kabel-Wand ist eine normale, flächige Wabenwand wie die linke; alle Löcher liegen **waagerecht und mittig** und sind von einem **2 mm breiten massiven Rahmen** umgeben, damit die ovale Öffnung klar erkennbar bleibt. **Waben in Rack-Platte und Kasten-Seitenwänden:** Die Rack-Platte trägt links und rechts der Fin-Schlitze gleich viele Waben (je 3 Spalten, der rechte Streifen ist das Spiegelbild des linken); die Seitenwände des Schubladen-Kastens tragen eine Wabenreihe mehr als bisher (11 statt 10, das Wabenfeld reicht bis 5 mm unter die Oberkante). **Drucklage:** Alle Wände liegen mit den Zapfen an der Unterkante flach auf dem Druckbett, die Rack-Platte wird immer gewendet (Zapfen nach oben). 17 verschiedene Druckteile, 26 Teile, 10 Platten. Erstellt und geprüft mit OpenSCAD 2026 (auch mit OpenSCAD 2021.01 lauffähig).

**Neu in v6.0.1:** Die Fins sind jetzt mit **je fünf quadratischen Füßen** (10 × 10 mm, 3 mm hoch) in **fünf quadratischen Durchgangsschlitzen** der Rack-Platte gesteckt (statt eines durchgehenden 150-mm-Schlitzes); die Stege zwischen den Schlitzen und die Blatt-Enden tragen das Blatt. Rack-Platte 60,4 → 79,3 cm³, Fin 17,3 → 14,3 cm³, Fin hinten 26,7 → 23,7 cm³; Gesamtvolumen 804,4 → **802,4 cm³**.

**Neu in v5.3 (vorher):** Schubladen-Kasten in der Bodenplatte verankert (Führungsnut mit Schwalbenschwanz) – in v6.0 durch die Zapfen-Taschen-Verbindung ersetzt.

**Neu in v4.4:** Die Schublade läuft auf **vier Rollen** (Ø 12 mm, lose
Steckteile) in **mitgedruckten Gabeln** unter ihren Seitenwänden, wird von
**Schienen** an den Innenflächen des Kastens geführt und hat eine
**Auszugssperre**: Fanglaschen am Schubladen-Boden schlagen nach 45 mm Auszug
auf Anschlagblöcke an den Kastenwänden an. Die Schublade steht dadurch 12 mm
höher, die Blende hat 2 mm Luft über der Platte und ist 2 mm niedriger
(94 statt 96 mm).

**Neu in v5.2:** **Kabelhalter oben auf den Fins.** Der mitgedruckte Kabelhalter jedes Fins sitzt jetzt **oben auf der Fin-Oberkante** – der Kanal verläuft parallel zur Fin-Länge, seine Unterkante liegt auf der Fin-Oberkante, und die **Öffnung zeigt nach oben**: Das USB-Kabel wird von oben in den Schlitz gedrückt und liegt dann auf dem Fin auf. Der Halter ragt am rechten Fin-Ende 3 mm als Nase über die Stirnseite. **Schublade nur gesteckt:** Der Boden der Schublade hat jetzt eine **Feder** an der Vorderkante, die in eine Tasche der Blende steckt (vorher stand der Boden nur an der Blende an); die Taschen der Blende sind 3 mm tief. **Griff scharfkantig an der Blende:** Die Griffleiste tritt mit voller Breite scharf aus der Blendenfläche aus, nur die Vorderseite und die Enden sind gerundet. **Waben offen:** Die Wabenöffnungen gehen standardmäßig durch beide Seiten (`wall_style = "honeycomb_open"`) – es gibt keine 1-Schicht-Haut mehr, nichts wird über offene Zellen gedruckt; die Haut bleibt als Option (`honeycomb_skin`). **Einheitliche Drucklage:** Ohne Haut liegen alle Teile im Drucklayout wie im Zusammenbau (Wände mit den Zapfen nach oben und den Taschen nach unten, Nuten oben); nur mit Haut werden sie für den Druck gewendet.

**Neu in v5.0 – parametrisch:** Das Modell lässt sich im **MakerWorld „Parametric Model Maker“** und im OpenSCAD-Customizer anpassen: Anzahl und Art der Gerätehalterungen (Fächer), Anzahl und Höhe der Schubladen, Höhe des Netzteil-Fachs, Anzahl der USB-Löcher, Bauart der Wände (massiv, Waben mit Haut, Waben offen), Schublade mit oder ohne Rollen, mit oder ohne Auszugssperre, Kabelhalter an den Fins mit wählbarem Durchmesser, Breite und Tiefe der Box. Die Standardwerte erzeugen das Modell in der aktuellen Fassung v6.3 (3 Smartphones, 2 Powerbanks, 1 Tablet); die drei Uhrenhalter sind optionale eigene Druckteile (`watch_row`). Siehe Abschnitt [Parametrisches Modell](#parametrisches-modell-makerworld).

**Neu in v5.1:** Die **Kabelhalter an den Fins** (seit v4.5) liegen längs zum Fin, seit v5.2 oben auf der Fin-Oberkante (siehe oben). Das USB-Kabel kommt von rechts aus dem Netzteil-Fach, läuft durch den Ring und fällt dann zum USB-Port des Geräts. Der Halter ist für nylonumwickelte USB-Kabel (ca. 4 mm) ausgelegt (`holder_d` anpassbar) und wird mit dem Fin mitgedruckt – es gibt kein zusätzliches Teil.

**Neu in v4.3:** Auch **Schubladen-Boden, Seiten- und Rückwand** haben jetzt die
Hexagon-Waben wie alle anderen Teile (10 mm massiver Rand schützt Nut,
Blendentasche und Ausklinkungen; seit v5.2 Waben offen, davor Haut innen).
Die Schublade wird dadurch rund 60 cm³ leichter
(gesamt 789,0 → 729,7 cm³).

**Neu in v4.2:** **Rundung nur an Außenkanten.** Die Wände sind jetzt
scharfkantig – ihre Ober- und Unterkanten und ihre Enden stecken in Nut,
Platte darüber und Ausklinkungen und liegen dort jetzt flächig an (vorher
waren sie gerundet und berührten die Nut nur mit einer Linie). Auch der
Schubladen-Boden und die Rückseite der Blende sind scharf; von den
Schubladen-Wänden ist nur die obere Kante gerundet (der offene Rand der
Schublade).

**Neu in v4.1:** Jede Platte hat außen einen **3 mm breiten Rand voller Dicke**
(kein dünner Steg mehr an der Plattenkante), und die Waben sind auf der
**Innenseite mit einer dünnen Haut geschlossen** (Option `honeycomb_skin`,
Standard seit v5.2: Waben offen) – bei Haut bleiben die Öffnungen von
außen sichtbar, innen sind die Flächen glatt (nichts fällt durch).

![Gesamtansicht](img/v6_iso.png)

## Maße

| | |
|---|---|
| Grundfläche | 210 × 145 mm (mit vorgestellter Schublade und Griff 161 mm tief) |
| Schubladen-Ebene | 100 mm (Bodenplatte 7 mm, davon ragen 4 mm unter die Wände; Wände 97 mm mit 6 mm Zapfen, vorn offen); Innenraum ca. 194 × 134 × 97 mm |
| Schublade | Korpus 188 × 125 × 82 mm, Blende 209 × 94 mm mit Griff (2 mm Luft über der Platte); Innenraum ca. 182 × 122 × 79 mm; Auszug 45 mm |
| Netzteil-Ebene | 48 mm (Platte 3 mm, vier Wände 45 mm hoch = Innenhöhe); Innenraum ca. 194 × 129 × 45 mm |
| Rack | Rack-Platte 210 × 160,4 × 6 mm (zwei Schichten: unten 3 mm Waben, oben 3 mm Rillen mit **15 durchgehenden schmalen Rillen** von vorn nach hinten; ragt 15,4 mm über die Grundfläche nach hinten hinaus, die letzten 12 mm tragen den Fussstreifen des hintersten Fins bzw. Uhrenhalters) mit acht schmalen Zapfen (3 mm breit, 3 mm hoch) an der Unterseite, sieben FINS 40 mm hoch, der hinterste 80 mm; optional drei Uhrenhalter (Säule 52 × 32 mm, Puck-Mitte 70 mm über dem Deck, 5° nach hinten geneigt, Teile 99,9 mm hoch) |
| Höhe ohne Geräte | 239 mm bis zur Blatt-Oberkante des hohen Fins hinter dem Tablet-Fach (dessen Kabelhalter ragt bis 245 mm auf; optional ragt die Säule der Uhrenhalter bis 251 mm auf, die Puck-Mitte liegt bei 224 mm, mit aufgelegten Uhren bzw. Band je nach Modell bis ca. 255 mm) |
| Höhe mit Geräten | ca. 317 mm (das Tablet ragt am weitesten auf) |

Fächer von vorn nach hinten: 2 × 20 mm (Powerbank), 3 × 20 mm (Smartphone),
1 × 25 mm (Tablet) = 125 mm, dazu 7 Fins à 2,9 mm = 20,3 mm, vorn 3 mm
Plattenrand → die Fin-Blätter enden bei 148,3 mm; der 12 mm tiefe Fussstreifen
des hintersten Fins (Fussplatte mit Rippen) steht auf dem Deck bis **157,4 mm**,
die gerundete Deckfläche endet bei **160,4 mm** (15,4 mm mehr als die
Grundfläche). Die 15 schmalen Rillen laufen **durchgehend von y = 3 mm**
(Vorderkante der ersten Fin-Reihe) **bis y = 157,4 mm** (Ende des hintersten
Fussstreifens); Fins und Uhrenhalter lassen sich entlang der Rillen an jede
y-Position stecken und der Abstand zwischen ihnen ist frei wählbar. Bei den
Uhrenhaltern ragt die nach hinten geneigte Säule in der hintersten Reihe
waagerecht bis etwa 174 mm nach hinten (rund 14 mm über die Rack-Platte
hinaus) – dort etwas Wandabstand lassen.

> **Tablet:** Ein 10"-Tablet ist quer etwa 250 mm lang und ragt seitlich je rund
> 20 mm über das Rack hinaus (Parametervorgabe `tablet = [250, 160, 8]`).
> Das ist stabil – es lehnt an dem 80 mm hohen hintersten Fin. Wer kein
> Überstehen möchte, stellt das Tablet hochkant in das 25-mm-Fach (dann 160 mm
> breit, passt innerhalb von 210 mm).

## Aufbau (Stecksystem)

Stapel von unten nach oben: **Bodenplatte** (7 mm, nur Taschen) → **Schubladen-Kasten** (Rückwand + zwei Seitenwände, vorn offen; Zapfen unten in der Bodenplatte, Taschen oben) → **Platte** (3 mm, acht durchgehende Löcher) → **Netzteil-Kasten** (vier Wände; Zapfen unten durch die Platte in die Taschen der Schubladen-Wände, Taschen oben) → **Rack-Platte** (acht schmale Zapfen unten in den geschlossenen Taschen der Netzteil-Wände, zweischichtig aus Wabenschicht und Rillenschicht, darauf die FINS). Jede Wand hat Zapfen nur an der Unterkante und Taschen nur an der Oberkante – nichts lässt sich verkehrt herum einstecken (siehe [Die Steckverbindungen](#die-steckverbindungen)).

| Bauteil | Anzahl | Größe (Drucklage, L × B × H) | Volumen |
|---|---|---|---|
| Bodenplatte (unterste Platte des Stapels, nur Taschen) | 1 | 210 × 145 × 7 mm mit acht blinden Taschen 6,3 mm tief von der Oberseite | 118,5 cm³ |
| Platte (Deckel der Schubladen-Ebenen, Boden des Netzteil-Fachs) | 1 | 210 × 145 × 3 mm mit acht durchgehenden Löchern | 50,4 cm³ |
| Rack-Platte (zweischichtig: Wabenschicht + Rillenschicht mit 15 durchgehenden Rillen, mit Zapfen) | 1 | 210 × 160,4 × 6 mm (3 mm Waben + 3 mm Rillen, Rillen 2,1 mm breit und 3 mm tief, durchgehend von y = 3 bis 157,4 mm) mit acht Zapfen 3 mm an der Unterseite (Druckhöhe 9 mm) | 152,7 cm³ |
| Rückwand Schubladen-Kasten | 1 | 204 × 103 × 5 mm (Körper 97 mm + zwei Zapfen 6 mm, oben geschlossene Taschen) | 60,5 cm³ |
| Seitenwand Schubladen-Kasten links | 1 | 136,4 × 103 × 7,7 mm (mit Schiene und Anschlagblock, zwei Zapfen unten, oben geschlossene Taschen) | 48,9 cm³ |
| Seitenwand Schubladen-Kasten rechts (Spiegelbild) | 1 | 136,4 × 103 × 7,7 mm (mit Schiene und Anschlagblock, zwei Zapfen unten, oben geschlossene Taschen) | 48,9 cm³ |
| Netzteil-Wand vorn / hinten | 2 | 204 × 51 × 5 mm (Körper 45 mm + zwei Zapfen 6 mm, oben geschlossene Taschen) | 34,0 cm³ |
| Netzteil-Wand links | 1 | 133,8 × 51 × 5 mm (oben geschlossene Taschen) | 23,7 cm³ |
| Netzteil-Wand rechts (Kabel) | 1 | 133,8 × 51 × 5 mm (oben geschlossene Taschen) | 23,2 cm³ |
| Fin (Fächer 1-6) mit Kabelhalter | 6 | 169 × 49,7 × 12 mm (Fuss: 5 Spalten mit je 3 durchgehenden Rippen + Fussplatte 10 × 12 mm; Halter sitzt oben auf der Fin-Oberkante und ragt 3 mm über das rechte Fin-Ende hinaus) | 14,5 cm³ |
| Fin hinten (Tablet, hoch) mit Kabelhalter | 1 | 169 × 89,7 × 12 mm | 24,0 cm³ |
| Blende (mit Griff) | 1 | 209 × 94 × 4 mm, Griff 12 mm hoch | 59,0 cm³ |
| Boden der Schublade | 1 | 188 × 125 × 3 mm (mit zwei Fanglaschen an den Seiten und 2,8 mm langer Feder an der Vorderkante; Druckmaß 192 × 127,8 mm) | 40,9 cm³ |
| Seitenwand Schublade links | 1 | 126,3 × 93 × 3 mm (mit zwei Gabeln für die Rollen) | 21,5 cm³ |
| Seitenwand Schublade rechts (Spiegelbild) | 1 | 126,3 × 93 × 3 mm (mit zwei Gabeln für die Rollen) | 21,5 cm³ |
| Rückwand Schublade | 1 | 188 × 80 × 3 mm | 28,4 cm³ |
| Rolle (Scheibe mit Nabe und Pilzkopf) | 4 | Ø 12 × 7 mm | 0,3 cm³ |
| **Summe** | **26 Teile (17 verschiedene Druckteile)** | | **878,3 cm³** |

Dazu kommen **optional** drei Uhrenhalter (je 1): Galaxy Watch 7 **81,2 cm³**,
Withings ScanWatch **75,3 cm³**, Xplora Kidzi **87,0 cm³** – zusammen
**243,5 cm³** (mit ihnen **1121,8 cm³**, 29 Teile / 20 verschiedene Druckteile;
ungerundet 243,53 bzw. 1121,79 cm³).
Die Tabelle rundet auf eine Nachkommastelle; ungerundet sind es 878,26 bzw.
1121,79 cm³ (Summe der gerundeten Einzelvolumina 878,3 bzw. 1121,8 cm³).

![Teileübersicht](img/v6_parts.png)

### Die Steckverbindungen

Jede Wand hat **Zapfen an der Unterkante** und **Taschen an der Oberkante** –
niemals umgekehrt. Die Zapfen stecken in den Taschen der Wand bzw. Platte
darunter, die Taschen an der Oberkante nehmen die Zapfen der Wand darüber auf.
Die Platten dazwischen sind flache Blätter mit durchgehenden Löchern an den
Zapfenpositionen: Die Zapfen der Wände ragen durch die Löcher hindurch und
greifen dahinter in die Taschen der nächsten Wand. Nur die zwei äußeren Platten
des Stapels weichen davon ab: Die **Bodenplatte** (unterste Platte, 7 mm dick)
hat keine Zapfen, sondern **acht blinde Taschen** von der Oberseite, und die
**Rack-Platte** (oberste Platte) hat **acht Zapfen an der Unterseite** für die
Taschen der Netzteil-Wände. Damit lässt sich keine Wand verkehrt herum
einstecken: Eine Wand, deren Zapfen zu den Taschen passen würden, steht auf dem
Kopf, und keine Platte lässt sich an eine falsche Stelle stecken.

| Verbindung | Maße | Wirkung |
|---|---|---|
| **Zapfen** an den Wand-Unterkanten | 10 mm lang, 6 mm hoch (3 mm Platte + 3 mm Greiftiefe), `deck_tenon_w` breit (Standard 3 mm; `max(1,2; min(3; wall − 1,6))`), mittig in der Wanddicke, an der Spitze 1 mm angefast, zwei je Wand | Stecken im schmalen Loch der Platte darunter (3,1 mm breit) und ragen 3 mm in die geschlossene Tasche an der Oberkante der Wand darüber; an der untersten Ebene stecken sie ganz in der blinden Tasche der Bodenplatte |
| **Taschen** an den Wand-Oberkanten (alle sieben Wände) | 10,1 mm lang (Zapfen + 0,1 mm Luft), 3,3 mm tief (3 mm Greiftiefe + 0,3 mm Luft), `deck_pocket_w` breit (Standard 3,1 mm) und mittig in der Wanddicke; bei `wall = 5` bleiben 0,95 mm Wand je Seite (bei `wall = 3`: 0,75 mm) | Nehmen die Zapfen der Wand darüber auf; an Außen- und Innenfläche bleibt Material stehen (nur nach oben offen) |
| **Taschen der Bodenplatte** | acht blinde Taschen, 10,1 × 3,1 mm, 6,3 mm tief von der Oberseite (0,7 mm Material bleiben unter dem Taschenboden) | Nehmen die Zapfen der Wände des Schubladen-Kastens auf (6 mm hoch, 0,3 mm Luft zum Taschenboden) – die Bodenplatte hat keine Zapfen |
| **Löcher in der Platte** | acht durchgehende Löcher, 10,1 × 3,1 mm | Die Zapfen der Wände darunter ragen durch; die Platte liegt auf den Wand-Oberkanten auf |
| **Zapfen der Rack-Platte** | acht, 10 mm lang, 3 mm hoch, 3 mm breit (`deck_tenon_w` wie alle Wandzapfen; bei `wall` unter 5 mm `wall` − 1,6 mm), 1 mm angefast, an der Unterseite | Stecken in **geschlossenen Taschen** an den Oberkanten der vier Netzteil-Wände – die Rack-Platte ist immer ganz oben und hat deshalb immer Zapfen |
| **Taschen der Netzteil-Wände (Rack-Zapfen)** | acht geschlossene Taschen an der Oberkante, je 10,1 × 3,3 mm im Grundriss, 3,1 mm breit (`deck_pocket_w` = `deck_tenon_w` + 0,1 mm), mittig in der Wanddicke (wie bei allen Wänden) | Umfassen die schmalen Zapfen der Rack-Platte von allen vier Seiten (nur nach oben offen); die Wand bleibt an Außen- und Innenfläche geschlossen |
| **Ausklinkungen** an den Wandenden | innere Wandhälfte (Boden 2,2 mm von der Außenfläche), 5,2 mm lang | Die Seitenwände stecken darin – die Ecken sind bündig und überlappen |
| **Fin-Füße** | je Fin 5 Spalten (Abstand 25 mm, insgesamt 150 mm lang, je 8 mm kürzer als das Blatt) mit je **3 schmalen, durchgehenden Rippen** nebeneinander (je 2 mm breit, 12 mm lang in y, 2,9 mm hoch, 0,2 mm in der Fussplatte verankert) und einer **Fussplatte** 10 × 12 × 1,2 mm auf dem Deck | Die Rippen stecken in 3 schmalen Rillen je Spalte (je 2,1 mm breit, 3 mm tief, **durchgehend von vorn nach hinten**, y = 3..157,4 mm, 15 Rillen) in der oberen Schicht der Rack-Platte; die Fussplatten liegen auf dem Deck auf und tragen Blatt bzw. Halter. Die Fins lassen sich entlang der Rillen an jede y-Position stecken – der Abstand zwischen ihnen ist frei wählbar |
| **Uhrenhalter-Fuß** | 1 Spalte (10 × 12 mm) je Halter: 3 schmale, durchgehende Rippen (2 × 2,9 mm, 12 mm lang in y) + Fussplatte 1,2 mm (wie ein Fin-Fuß, aber nur eine Spalte) | Steckt in einer der fünf Spalten (Vorschau: in einer Fin-Reihe); seine y-Position ist wie bei den Fins entlang der durchgehenden Rillen frei wählbar. Drei Halter sitzen in den Spalten 1, 3 und 5 (Abstand 70 mm) statt des Fins. Die Säulen (52 × 32 mm, Abstand 18 mm) tragen die Uhren mit geschlossenem Band; zwei Fächer davor und zwei dahinter müssen leer sein |
| **Ladeadapter-Aufnahme** | U-Aufnahme in der Vorderfläche der Säule: unten Adaptermaße + `watch_fit` (0,4 mm, also 0,2 mm je Seite), nach oben als breiter Kanal bis zur Säulenoberkante offen; Taschentiefe = Adapterhöhe − 0,4 mm; Galaxy rund Ø 29,7 mm, Withings rund Ø 35,4 mm, Xplora 10,4 × 20,4 mm | Der Adapter wird von oben in die U-Aufnahme gesetzt; seine Oberfläche steht 0,4 mm vor der Vorderfläche, die Uhr liegt mit der Rückseite auf dem Adapter (nicht auf der Säule), Display nach vorn, 12-6 waagerecht. Die Säule ist 5° nach hinten geneigt, dadurch liegt der Puck auf seinem Taschenboden. Das Ladekabel läuft oben aus der offenen Aufnahme heraus |
| **Uhrenhalter-Aufbau** | Fussrippen 2,9 mm hoch (3 Rippen 2 × 12 mm in y) + Fussplatte 10 × 12 × 1,2 mm, Auslauf 10 × 12 → 52 × 32 mm (21 mm hoch; in x 45°, in y flacher), Säule 52 × 32 mm mit 4 mm Eckenradius, 5° nach hinten geneigt, innen hohl (3,5 mm Wand, Kammer nach oben offen) | Aufrecht ohne Stützen druckbar (Druckhöhe 99,9 mm); die Säule ist wristsähnlich (umlaufend rund 161 mm) und nimmt das geschlossene Band von oben auf; Puck-Mitte 70 mm über dem Deck, Säulenoberkante 97 mm über dem Deck; Kanten scharf |
| **Schublade:** Taschen in der Blende | 3 mm tief; zwei senkrechte für die Seitenwände, eine waagerechte an der Unterkante des Bodens | Nehmen die Enden der Seitenwände und die Feder des Bodens auf |
| **Schublade:** Feder am Boden | 3 mm dick (Bodendicke), 2,8 mm tief in der Tasche (3 mm tief), zwischen den Seitenwänden | Der Boden steckt in der Blende – die Schublade ist auch vorn nur gesteckt |
| **Schublade:** Nut im Boden | 1 mm tief, 3,2 mm breit (links, rechts, hinten) | Seiten- und Rückwand stehen darin |
| **Schublade:** Ausklinkungen an der Rückwand | innere Hälfte, 3,2 mm lang | Nehmen die hinteren Enden der Seitenwände auf |
| **Rollen:** Gabeln an den Schubladen-Seitenwänden | 14 mm breit, 13 mm unter der Unterkante, Loch Ø 3,5 mm | Nehmen die Nabe der Rolle auf; der Pilzkopf (Ø 4 mm) der Nabe hält die Rolle hinter der Gabel |
| **Schienen** an den Kasten-Seitenwänden | 3 mm hoch, 2,7 mm dick, ganze Wandlänge, 60 mm über der Plattenunterseite | Führen die Schublade mit 0,3 mm Luft |
| **Auszugssperre:** Fanglaschen am Schubladen-Boden | 2 mm breit, 6 mm lang, an beiden hinteren Ecken | Schlagen nach 45 mm Auszug auf die Anschlagblöcke (8 × 8 mm) an den Kasten-Seitenwänden |

Die Zapfen sind an der Spitze 1 mm angefast, damit sie leicht in die Taschen
laufen. Zapfen, Taschen und Löcher haben **0,1 mm Luft je Seite**
(`fit_tenon = 0.1`); die übrigen Verbindungen (Fins, Uhrenhalter-Füße,
Schublade, Rollen) haben 0,05 mm Luft je Seite (`fit = 0.1`). Die
Adapter-Aufnahmen der Uhrenhalter haben `watch_fit = 0.4` mm (0,2 mm je
Seite).

**Reibungssitz statt Abhebesperre:** Die Zapfen stecken mit 0,1 mm Luft je
Seite in den Taschen und rutschen nicht von selbst heraus – der Kasten lässt
sich an den Seitenwänden hochheben, die Ebenen lassen sich aber ohne Werkzeug
trennen. Eine Führungsnut mit Feder (bis v5.3) gibt es nicht mehr; die Platten
sind glatte Blätter ohne Nuten, Zapfen oder Eckblöcke – nur die Bodenplatte
hat Taschen und nur die Rack-Platte hat Zapfen. Sitzt eine Verbindung zu
stramm, `fit_tenon` auf 0,15 erhöhen; wackelt sie, auf 0,05 verringern und die
Teile neu exportieren.

![Steckverbindungen auseinandergezogen](img/v6_joint.png)

*Explosionsansicht des Stapels: Bodenplatte (grau) mit den blinden Taschen,
Wände des Schubladen-Kastens (blau) mit Zapfen unten und Taschen oben, Platte
(weiß) mit acht Löchern, Wände des Netzteil-Kastens (orange) mit Zapfen unten.*

![Steckverbindung an der Rack-Platte (auseinandergezogen)](img/v6_joint_rack.png)

*Netzteil-Kasten (orange) und Rack-Platte (grün) mit ihren Zapfen an der
Unterseite, auseinandergezogen.*

#### So stecken die Teile zusammen (Schnittbilder)

Die Schnittbilder zeigen den Zusammenbau im Schnitt (OpenSCAD-Vorschau mit Farben:
Bodenplatte und Platten grau bzw. weiß, Schubladen-Kasten blau, Netzteil-Kasten
orange, Rack-Platte grün). Vorn ist in den Schnitten durch die Seitenwand links.

![Stapelreihenfolge](img/v6_stack.png)

*Stapelreihenfolge: 1 Bodenplatte (7 mm, nur Taschen), 2 Wände des
Schubladen-Kastens (Zapfen unten, Taschen oben), 3 Platte (nur Löcher), 4 Wände
des Netzteil-Kastens (Zapfen unten, Taschen oben), 5 Rack-Platte (Zapfen unten,
darauf die Fins). Alle Wände stehen mit den Zapfen nach unten; die Rack-Platte
kommt mit den Zapfen nach oben gedruckt und wird zum Einbau umgedreht.*

![Schnitt durch den ganzen Stapel](img/v6_section.png)

*Schnitt durch die linke Seitenwand (Blick von innen): **A** Bodenplatte mit
dem Zapfen der Kastenwand in ihrer Tasche, **B** Platte des Netzteil-Fachs – die
Zapfen der Netzteil-Wand ragen durch die Platte in die Taschen der
Schubladen-Kastenwand, **C** Rack-Platte mit ihrem Zapfen in der Tasche der
Netzteil-Wand.*

![Verbindung an der Bodenplatte](img/v6_section_base.png)

*Ausschnitt A: Der Zapfen der Seitenwand (6 mm hoch) steckt in der blinden Tasche
der Bodenplatte (6,3 mm tief, 0,3 mm Luft zum Taschenboden).*

![Zapfen der Rückwand in der Bodenplatte](img/v6_section_back.png)

*Hinten (Schnitt durch den linken Zapfen der Rückwand): Der Zapfen der Rückwand
steckt in der Tasche der Bodenplatte.*

![Zapfen durch die Platte](img/v6_section_plate.png)

*Ausschnitt B: Der Zapfen der Netzteil-Wand (6 mm) steckt durch das Loch der
Platte (3 mm) und 3 mm in die Tasche an der Oberkante der Kastenwand (3,3 mm
tief, 0,3 mm Luft).*

![Zapfen der Rack-Platte](img/v6_section_rack.png)

*Ausschnitt C: Der Zapfen der Rack-Platte (3 mm) steckt in die Tasche an der
Oberkante der Netzteil-Wand (3,3 mm tief).*

![Schnitt durch die Schublade](img/v6_section_drawer.png)

*Schublade im Schnitt durch die linke Seitenwand (Blick von innen, vorn links):
Blende (grau) mit der Feder des Bodens in ihrer Tasche, Boden mit Nut, Seitenwand
(blau) vorn in der Tasche der Blende und hinten in der Ausklinkung der Rückwand
(orange), unten die Gabeln mit den Löchern für die Rollen-Naben.*

### Rundungen

Gerundet (`round_edges = true`) sind nur Kanten, die im zusammengebauten
Zustand **außen** liegen. Jede Kante, die in einer Steckverbindung steckt,
bleibt scharf, damit sie dort voll aufliegt (kein Spalt, keine Kippkante):

| Teil | Ecken im Grundriss | Kanten über die Dicke |
|---|---|---|
| Platte | Radius 4 mm | Rand außen rundum voll gerundet (Radius = halbe Dicke, 1,5 mm) – der Plattenrand steht 3 mm vor den Wänden heraus; Löcher scharf |
| Rack-Platte (6 mm) | Radius 4 mm | Rand außen rundum voll gerundet (Radius = halbe Dicke, 3 mm); Rillen, Zapfen und Waben scharf |
| Bodenplatte (7 mm) | Radius 4 mm | Ober- und Unterkante je mit Radius 1,5 mm gerundet, dazwischen ein gerader Mantel; die Taschen bleiben im vollen Material und sind scharf |
| Zapfen der Rack-Platte | – | scharf (stecken in den Taschen der Netzteil-Wände) |
| Fins | obere Ecken des Seitenprofils Radius 6 mm (`fin_r`) | Oberkante und Stirnkanten voll gerundet (1,45 mm = halbe Fin-Stärke); Unterkante, Fussrippen, Fussplatte und Kabelhalter scharf (liegen auf bzw. stecken in der Rack-Platte) |
| Uhrenhalter | Säule 52 × 32 mm mit 4 mm Eckenradius, 5° nach hinten geneigt | Fuss, Auslauf, Säule, U-Aufnahme und Hohlkammer scharf |
| Wände (alle sieben) | Rechtwinklig | **scharf** – die Unterkante liegt an der Platte auf, Zapfen und Taschen stecken, die Enden in den Ausklinkungen |
| Blende (Schubladen-Front) | Radius 4 mm | Vorderseite gerundet (Radius 2 mm), Rückseite scharf (liegt an den Schubladen-Wänden) |
| Griff | runde Enden (Radius 4 mm) | Vorderseite gerundet (Radius 4 mm = halbe Griffhöhe); an der Blende scharfkantig (volle Breite, kein Übergangsradius) |
| Schubladen-Wände (Seiten, hinten) | Rechtwinklig | nur die obere Kante gerundet (Radius 1,5 mm, offener Rand der Schublade); Unterkante in der Nut des Bodens und die Enden in den Taschen scharf |
| Schubladen-Boden | Rechtwinklig | **scharf** (liegt mit der Nut an den Wänden, vorn in der Blende) |
| Rollen | – | scharf; nur der Pilzkopf der Nabe ist 45° angefast (Einführung beim Einsetzen) |
| Gabeln an den Schubladen-Seitenwänden | unten gerundet (Radius 3 mm) | scharf (stehen mit 1 mm Luft über der Platte, die Nabe läuft im Loch) |

Zapfen, Taschen, Löcher, Rillen und Ausklinkungen sind immer scharf und
passgenau. Mit `round_edges = false` werden alle Kanten scharf.

### Griff der Schublade

Die Blende trägt mittig eine Griffleiste (60 × 8 mm, steht 12 mm vor die
Blende). Sie ist ein Teil der Blende und wird mit ihr gedruckt. Die Leiste
tritt mit voller Breite scharf aus der Blendenfläche aus; nur ihre Vorderseite
ist gerundet (Halbkreis, Radius 4 mm) und die Enden sind in der Draufsicht
rund.

![Schublade (Explosionszeichnung)](img/v6_drawer.png)

### Rollen, Schienen und Auszugssperre

Die Schublade läuft auf **vier Rollen** (Scheibe Ø 12 × 2,5 mm mit Nabe Ø 3,3 mm
und Pilzkopf Ø 4 mm – je Rolle ein Teil, 7 mm hoch gedruckt). Jede
**Seitenwand der Schublade** trägt unten zwei **Gabeln**: Sie werden mit der
Wand mitgedruckt (in der Wandebene, 14 mm breit, 13 mm unter der Unterkante,
unten gerundet) und haben ein 3,5-mm-Loch. Die Rolle wird **von innen durch
das Gabelloch** gesteckt – die Scheibe läuft innen neben der Gabel (0,5 mm
Luft), die Nabe sitzt im Loch, der Pilzkopf schnappt hinter der Gabel und
hält die Rolle: kein loses Verbindungsteil, kein Kleber. Die Nabe ist hohl
(Wand 0,8 mm) und dehnt sich beim Einsetzen über den Pilzkopf.

Die Rollen laufen auf der Platte des Kastens. Die Schublade steht dadurch
12 mm höher (Oberkante des Bodens 18 mm über der Plattenunterseite), die
Blende schließt 2 mm über der Platte ab und ist 94 mm hoch. Die Rollenachsen
liegen 55 mm (vorn) und 115 mm (hinten) hinter der Vorderkante der Platte.

**Schienen** (3 mm hoch, 2,7 mm dick) auf den Innenflächen der beiden
Kasten-Seitenwände führen die Schublade (0,3 mm Luft zu den
Schubladen-Seitenwänden). Sie reichen über die ganze Wandlänge und werden
mit der Wand mitgedruckt.

**Auszugssperre:** An jeder hinteren Ecke des Schubladen-Bodens sitzt eine
2 mm breite, 6 mm lange **Fanglasche** (mit dem Boden mitgedruckt). Nach
**45 mm Auszug** trifft sie auf einen **Anschlagblock** (8 mm lang, 8 mm
hoch, 2,7 mm dick) an der Innenfläche der Kasten-Seitenwand. Die Schublade
lässt sich dadurch nicht ganz herausziehen; die vorderen Rollen bleiben
auf der Platte, und der Schwerpunkt der Schublade bleibt hinter der
vorderen Rollenachse.

![Schublade mit Rollen auf der Platte](img/v6_roller.png)

*Die Schublade steht auf vier Rollen; unter den Seitenwänden ragen die Gabeln
mit den Rollen-Naben.*

![Rolle in der Gabel](img/v6_roller_detail.png)

*Hintere linke Gabel mit auseinandergezogener Rolle: Die Scheibe liegt innen
neben der Gabel, die Nabe steckt im Gabelloch, der Pilzkopf dahinter.*

![Auszugssperre](img/v6_stop.png)

*Auszugssperre: Fanglasche (rot) am Schubladen-Boden kurz vor dem
Anschlagblock (grün) an der Kastenwand; oben links die Schiene.*

### Weitere Schubladen-Ebene

Jeder Schubladen-Kasten trägt oben eine Platte mit acht Löchern, und die
Taschen an den Oberkanten der Wände bleiben frei – weitere Schubladen-Ebenen
lassen sich also einfach aufstapeln: `drawer_levels = 2` in `organizer.scad`
setzen und die Platten mit `pwsh -File .\make_3mf.ps1 -DrawerLevels 2` erzeugen
(fünf zusätzliche Platten). Jede Ebene erhöht den Stapel um 100 mm. Die Zapfen
der Wände der oberen Ebene stecken durch die Löcher der Platte in den Taschen
der Wände der Ebene darunter – jede Ebene sitzt formschlüssig auf der Ebene
darunter; nur die unterste Platte des Stapels ist eine Bodenplatte (7 mm, mit
blinden Taschen).

![Zwei Schubladen-Ebenen](img/v6_iso_2drawers.png)

![Explosionszeichnung](img/v6_exploded.png)

## Wabenstruktur

Platten, Wände, Fins und Schublade haben eine **dichte Hexagon-Wabenstruktur** (Zellweite 6 mm, Steg
1,7 mm = 4 Perimeter). Sie sparen Material, lassen Luft an das Netzteil und
machen die Teile steif, ohne sie schwer zu machen. Die Waben werden als
Öffnungen bereits in 2D aus dem Grundriss geschnitten und gehen **durch die
ganze Dicke** (`wall_style = "honeycomb_open"`, Standard seit v5.2): Das Muster
ist von beiden Seiten zu sehen, beim Druck wird nichts über offene Zellen
überbrückt. **Ausnahme Rack-Platte:** Sie ist zweischichtig; die Waben liegen
nur in der unteren 3-mm-Schicht (offen nach unten, nach oben durch die massive
Rillenschicht geschlossen), die obere 3-mm-Schicht trägt die Rillen. Kleine
Teile können bei den übrigen Teilen durch die Öffnungen fallen – wer das nicht
möchte, wählt `solid` (alles massiv) oder `honeycomb_skin` (Öffnungen auf der
Innenseite mit einer 0,2 mm dicken Haut geschlossen, eine Schicht, Parameter
`hex_skin`).

**Drucklage:** Jedes Teil liegt flach auf dem Druckbett, die Wabenstege stehen
senkrecht darauf; die Öffnungen gehen durch, es gibt keine Brücken über den
Zellen. Im Drucklayout liegen alle Wände mit den **Zapfen nach unten** an der
Unterkante und den Taschen an der Oberkante - so wie sie eingebaut werden -,
und die Taschen der Bodenplatte zeigen nach oben. Die **Rack-Platte** wird
immer gewendet gedruckt (Zapfen nach oben, die Rillen liegen unten auf dem
Druckbett; bei `honeycomb_skin` liegt ihre Haut damit unten auf dem Druckbett;
die 15 durchgehenden, 2,1 mm breiten Rillen werden am Ende der 3-mm-Rillenschicht
von der soliden Wabenschicht mit langen, geraden Brücken (2,1 mm Spannweite)
geschlossen - ohne Stützen). Bei `honeycomb_skin` liefern die STL-Dateien das Teil so gedreht, dass
die Haut die **erste Schicht auf dem Druckbett** ist, wo die Innenseite keinen
Aufbau trägt: Platten des Netzteil-Fachs und weitere Platten (die Löcher liegen dann offen auf dem Bett; die Bodenplatte mit ihren Taschen oben wird nicht gewendet, ihre Haut liegt bereits unten; der 3 mm
breite Plattenrand außerhalb der Waben steht die ersten 1 mm als Ring allein
auf dem Bett und ist darüber wieder mit der Platte verbunden – unproblematisch),
Schubladen-Boden (Nut und Fanglaschen liegen in der Plattenebene), Seitenwände
der Schublade (die Gabeln zeigen dann nach oben) und die Netzteil-Wände links
und rechts (die Kabel-Löcher gehen durch die ganze Dicke). Die Blende liegt mit
der Haut unten. Bei den **Rückwänden** (Kasten, Netzteil vorn/hinten, Schublade;
Ausklinkung an den Enden innen), den **Fins** (Kabelhalter oben auf dem
Blatt) und den **Kasten-Seitenwänden mit Schiene und Anschlagblock** ist die
Haut bei dieser Option die letzte Schicht
und überbrückt die Waben (Spannweite höchstens 7 mm – problemlos ohne Stützen).
Im Zusammenbau liegt die Haut bei allen Teilen innen.

![Waben im Rack](img/v6_rack.png)

Massiv bleiben nur die Bereiche, die Kräfte tragen oder abdichten müssen:

| Bauteil | Waben | Massiv |
|---|---|---|
| Platten | Fläche innerhalb des 10-mm-Wabenrandes (davor der 3 mm Plattenrand) | Plattenrand, 1,5 mm um die Löcher (Platte) bzw. Taschen (Bodenplatte) der Zapfenpositionen |
| Wände | Fläche innerhalb des 10-mm-Randes; bei den Seitenwänden des Schubladen-Kastens bis 5 mm unter die Oberkante (11 Wabenreihen statt 10, die oberste Reihe mit 11,7 mm Rand) | Rand, Zapfen, 1,5 mm um die Taschen an der Oberkante; bei den Seitenwänden des Schubladen-Kastens zusätzlich die Bereiche von Schiene und Anschlagblock |
| Netzteil-Wand rechts (Kabel) | dasselbe flächige Wabenmuster wie die linke Wand (volle Fläche, 10 mm Rand) | Rand, Zapfen, Taschen an der Oberkante; um jedes waagerechte, mittige Langloch ein 2 mm breiter massiver Rahmen, der die Wabenstege überdeckt (keine Zelle wird ausgelassen) |
| Rack-Platte | **untere 3-mm-Schicht** (Wabenschicht): Fläche innerhalb des 10-mm-Randes (davor 3 mm Plattenrand), zwischen den fünf durchgehenden Rillenstreifen; **obere 3-mm-Schicht** (Rillenschicht): keine Waben, nur die 15 durchgehenden Rillen | In der Wabenschicht 1,5 mm um die durchgehenden Rillen (je Spalte ein 11,1 mm breiter massiver Streifen) und um die Zapfen an der Unterseite; in der Rillenschicht die Rillen (2,1 mm breit, 3 mm tief, durchgehend von y = 3 bis 157,4 mm) und die Zapfen |
| Fins | Blatt zwischen Fuß und Oberkante | Fussplatte (1,2 mm) und Fussrippen unter dem Blatt, massive Unterkante (5 mm) und Oberkante (3 mm, Auflage der Geräte) |
| Kabelhalter an den Fins | – | Ring und Sattel massiv (funktionales Kleinteil, mit dem Fin gedruckt) |
| Uhrenhalter | keine Waben | Fuss, Auslauf und Säule mit 3,5 mm Wand massiv (Hohlkammer nach oben offen; keine Waben) |
| Blende | Fläche zwischen Rand, Taschen und Griff | Rand, Bereich der Taschen, Bereich des Griffs |
| Schubladen-Boden und -Wände | Fläche innerhalb des 10-mm-Randes | Rand, Nut des Bodens, Bereiche um Blendentasche und Ausklinkungen |

Schalter:

| Parameter | Standard | Wirkung |
|---|---|---|
| `wall_style` | `"honeycomb_open"` | Bauart: `solid` = alles massiv, `honeycomb_skin` = Waben mit Haut, `honeycomb_open` = Waben mit durchgehenden Öffnungen |
| `hex_plate` | `true` | Waben auch in den Platten (Böden) und in der unteren Schicht der Rack-Platte. `false` = **geschlossene Böden** und massive Rack-Platte (nur Rillen); Waben in Wänden, Fins und Blende bleiben |
| `hex_c`, `hex_t`, `hex_border` | 6, 1.7, 10 | Zellweite, Stegbreite (4 Perimeter), massiver Rand |
| `hex_skin` | 0.2 | Dicke der Waben-Haut auf der Innenseite (eine Schicht); `0.4` = zwei Schichten. Nur wirksam bei `wall_style = "honeycomb_skin"` |
| `fin_foot`, `fin_cap` | 5, 3 | Massiver Fuß und massive Oberkante der Fins |

> **Boden des Netzteil-Fachs:** Mit offenen Waben (Standard) gehen die
> Öffnungen durch den Boden – kleine Teile können in die Schublade
> darunter fallen. Wer das nicht möchte, setzt `hex_plate = false`
> (geschlossene Böden, massive Rack-Platte) oder `wall_style =
> "honeycomb_skin"` und exportiert die Platten neu (`export_stl.ps1`).

## Material

Modelliertes Volumen aller 26 Standardteile: **878,3 cm³** (Summe der
gerundeten Einzelvolumina; ungerundet 878,26 cm³). Die drei optionalen
Uhrenhalter haben zusammen **243,5 cm³** (Galaxy 81,2, Withings 75,3,
Xplora 87,0 cm³; ungerundet 243,53 cm³) – mit ihnen **1121,8 cm³** (Summe
der gerundeten Einzelvolumina; ungerundet 1121,79 cm³).

Geschätztes Druckgewicht insgesamt **ca. 750–800 g** (0,2 mm Schichten,
2 Wandloops, 15 % Füllung; die 3–5 mm dünnen Teile werden überwiegend massiv
gedruckt; mit den drei Uhrenhaltern (Säulen mit 3,5-mm-Wand, Kammer offen)
kommen rund 110–150 g dazu). Der
genaue Wert steht in Bambu Studio nach dem Slicen unten links.

> **Hinweis:** Die Wabenstege (1,7 mm) druckt der Slicer massiv, während er
> massive 5-mm-Wände ohnehin hohl druckt (Wandloops + Infill). Die Waben sparen
> deshalb weniger Filament als das Volumen vermuten lässt – ihr Gewinn liegt in
> Steifigkeit, Belüftung und Optik. Wer Filament sparen will, druckt mit
> 2 statt 3 Wandloops (Bambu-Standard).

## Druckplan (11 Platten, +5 je zusätzlicher Schubladen-Ebene)

Alle Dateien liegen in `plates/` – **jede Datei ist eine Platte**: öffnen,
slicen, drucken. Jedes Teil liegt bereits flach und in Druckausrichtung auf dem
Bett (Drucklage = liegend, Dicke in Z). Keine Platte braucht länger als wenige
Stunden.

| Platte | Datei | Teile | Raumbedarf |
|---|---|---|---|
| 1 | `plates/plate_1.3mf` | Bodenplatte (7 mm dick, nur Taschen) | 210 × 145 × 7 mm |
| 2 | `plates/plate_2.3mf` | Rückwand + Seitenwand Schubladen-Kasten links | 5 bzw. 7,7 mm hoch |
| 3 | `plates/plate_3.3mf` | Seitenwand Schubladen-Kasten rechts (Spiegelbild) + Blende mit Griff | 7,7 bzw. 16 mm hoch |
| 4 | `plates/plate_4.3mf` | Boden der Schublade + Seitenwand der Schublade links (mit Gabeln) | 3 mm hoch |
| 5 | `plates/plate_5.3mf` | Rückwand + Seitenwand der Schublade rechts (Spiegelbild) + 4 Rollen | 3 bzw. 7 mm hoch |
| 6 | `plates/plate_6.3mf` | Platte (Netzteil-Fach) | 210 × 145 × 3 mm |
| 7 | `plates/plate_7.3mf` | 4 Wände des Netzteil-Kastens (rechte Wand mit Kabel-Löchern) | 5 mm hoch |
| 8 | `plates/plate_8.3mf` | Rack-Platte (Wabenschicht + Rillenschicht mit 15 durchgehenden Rillen) mit Zapfen (zum Drucken gewendet, Zapfen nach oben, Rillen unten) | 210 × 160,4 × 9 mm hoch |
| 9 | `plates/plate_9.3mf` | 4 Fins (40 mm) | 12 mm hoch |
| 10 | `plates/plate_10.3mf` | 2 Fins (40 mm) + hoher Fin (80 mm) | 12 mm hoch |
| 11 | `plates/plate_11.3mf` | 3 Uhrenhalter (Galaxy Watch 7, Withings ScanWatch, Xplora Kidzi), aufrecht, Säule mit offener U-Aufnahme | 99,9 mm hoch, Grundfläche je 10 × 12 mm (Brim empfohlen) |

Platte 11 ist optional – wer keine Uhrenhalter braucht, lässt sie weg. Bei
`-DrawerLevels 2` erzeugt das Skript fünf zusätzliche Schubladen-Platten
(insgesamt 16).

**Gesamtprojekt für MakerWorld:** `plates/smartphone-organizer_v6.5.3mf` enthält alle
**elf** Platten in einer Bambu-Studio-Projektdatei; die Druckereinstellungen sind
als Profil-IDs hinterlegt (Bambu Lab P1S 0.4 Düse, Prozess 0.20mm Standard,
Bambu PLA Basic – andere Profile über `-PrinterId`, `-ProcessId`, `-FilamentId`
beim Erzeugen). Zum Drucken eines einzelnen Teils nehmen Sie die Einzeldateien;
die Projektdatei ist dafür da, in Bambu Studio alle Platten auf einmal zu slicen
und das Projekt als Druckprofil (3MF) hochzuladen.

### Druckeinstellungen (Empfehlung)

| Einstellung | Wert |
|---|---|
| Düse | 0,4 mm |
| Schichthöhe | 0,2 mm |
| Perimeter/Wände | 2 (Bambu-Standard) |
| Füllung | 15 % |
| Stützen | **keine** |
| Brim | bei den Fins nicht nötig (Fussplatte 10 × 12 mm, flaches Blatt); bei den aufrecht gedruckten Uhrenhaltern (10 × 12 mm Grundfläche, 99,9 mm hoch) **Brim ca. 5 mm** empfohlen |

## Montage

1. **Bodenplatte** auf den Tisch stellen (7 mm dick; die acht Taschen zeigen
   nach oben – zwei hinten, zwei vorn, zwei links, zwei rechts, jeweils in
   Höhe des Plattenrandes).
2. **Rückwand** des Kastens mit ihren beiden **Zapfen an der Unterkante** in
   die beiden hinteren Taschen der Bodenplatte stecken (Außenfläche außen
   bündig mit dem Plattenrand, der Plattenrand steht davor). Dann die
   beiden **Seitenwände** aufsetzen: Zapfen in die seitlichen Taschen,
   Enden in die **Ausklinkungen** der Rückwand schieben (bis 0,3 mm vor
   der Rückwand). Links gehört das Teil `wall_side` hinein, rechts
   `wall_side_r` – sein **Spiegelbild** (eigenes Druckteil; Schiene und
   Anschlagblock zeigen bei beiden nach innen). Jede Wand steht mit den
   **Zapfen nach unten** und den **Taschen an der Oberkante nach oben** –
   eine Wand, deren Zapfen zu den Taschen der Nachbarwand passen würden,
   steht auf dem Kopf. Passt eine Seitenwand nicht in die Taschen, ist sie
   auf den Kopf gestellt (Zapfen nach oben) oder es ist die falsche Seite
   (links und rechts tauschen). Die Zapfen sitzen mit 0,1 mm Luft je Seite
   in den Taschen – der Kasten hält durch Reibung, lässt sich aber ohne
   Werkzeug wieder trennen.
 3. **Schublade** zusammenstecken – alles gesteckt, ohne Kleber: Boden mit
    der Nut nach oben und der Feder nach vorn, Seitenwände und Rückwand
    hineinstecken (Seitenwände hinten in die Ausklinkungen der Rückwand).
    Links das Teil `drawer_side`, rechts `drawer_side_r` (Spiegelbild).
    Bei beiden Seitenwänden gehört das Ende neben der nächsten Gabel
    (11 mm Abstand) nach **hinten** – dann liegen die Gabeln auf beiden
    Seiten einander gegenüber. Dann die Blende aufsetzen: die beiden
    senkrechten Taschen der Blende über die vorderen Enden der Seitenwände
    und die waagrechte Tasche an ihrer Unterkante über die Feder des
    Bodens schieben (die Feder steckt 2,8 mm in der Blende). Die Blende
    schließt vorne bündig mit den Wänden ab. Schublade in den
    Kasten schieben. Dabei die **Rollen** von innen durch die Gabel-Löcher
    stecken (Scheibe innen, Nabe im Loch, Pilzkopf hinten – die Nabe dehnt
    sich beim Einsetzen). Die Rollen laufen auf der Platte; die Schublade
    lässt sich 45 mm ausziehen, bis die Fanglaschen an den Anschlagblöcken
    anschlagen.
4. **Platte** (Deckel des Kastens, Boden des Netzteil-Fachs) aufsetzen: die
   acht **Löcher** der Platte über die Zapfen der drei Wände stülpen, bis
   die Platte auf den Wand-Oberkanten aufliegt. Die Zapfen ragen 3 mm durch
   die Löcher hindurch nach oben – dort greifen sie in die Taschen der
   Netzteil-Wände.
5. **Netzteil-Kasten** aufbauen: die **Zapfen** der vorderen, hinteren und
   linken Wand (an der Unterkante) durch die Löcher der Platte in die
   **Taschen an den Oberkanten** der Wände darunter stecken; die Enden der
   linken Wand in die Ausklinkungen der vorderen und hinteren Wand.
   Netzteil einlegen, USB-Kabel und Netzkabel anschließen.
6. **Rechte Wand (Kabel)** einsetzen: Zapfen in die Taschen der
   Kasten-Seitenwand darunter, Enden in die Ausklinkungen der vorderen und
   hinteren Wand; das größere C7-Loch zeigt nach **hinten**. Die **Kabel**
   von innen durch die Langlöcher nach außen führen – die Stecker passen
   durch die Löcher (erst Stecker, dann Kabel).
7. **Rack-Platte** aufsetzen (die Platte ist im Druck mit den Zapfen nach
   oben und den Rillen unten gedruckt; zum Einbau wenden): die acht
   **schmalen Zapfen an der Unterseite** in die **geschlossenen Taschen an den
   Oberkanten** der vier Netzteil-Wände stecken, die Platte liegt auf den
   Wand-Oberkanten auf. Die Rillenschicht zeigt nach oben; 15 schmale Rillen
   (5 Spalten × 3) laufen **durchgehend von vorn nach hinten** (y = 3 bis
   157,4 mm), ohne Unterbrechung. Dann die **FINS** mit dem Fuß voran in die
   Rillen stecken: die sechs 40-mm-Fins und der 80-mm-Fin in die hinterste
   Reihe – oder die Fins entlang der Rillen frei verteilen, wie es die
   Geräte und gewünschten Abstände verlangen (eine Fin-Reihe belegt 12 mm
   in y, der Fin passt an jede y-Position von 3 bis 145,4 mm). Jeder Fin hat
   fünf Spalten mit je drei durchgehenden schmalen Rippen; sie füllen die
   5 × 3 Rillen, und die Fussplatten (10 × 12 mm) liegen auf dem Deck auf.
   Die Fins lassen sich jederzeit verschieben, umstecken oder herausnehmen.
   Die Kabelhalter sitzen bei allen Fins oben auf der Fin-Oberkante am
   rechten Ende (Öffnung nach oben).

8. **Kabel** durch die Langlöcher der rechten Wand nach außen führen, um den
    Rand der Rack-Platte herum nach oben und jedes USB-Kabel von **oben** in
    die Öffnung des Kabelhalters am Fin vor dem Fach drücken: Die Lippen
    weichen auseinander, das Kabel schnappt in den Kanal. Es liegt dann
    der Länge nach im Ring auf der Fin-Oberkante (Kanal parallel zur
    Fin-Kante), kommt von rechts und fällt mit seinem Ende vor dem Fin
    zum USB-Port des Geräts herab. Der Halter sitzt oben auf dem Fin, zu
    dem das Gerät im Fach dahinter lehnt; das Tablet vor einem hohen Fin
    lehnt an dessen Oberkante und hält dem nach hinten versetzten Halter
    rund 1 mm Abstand.

9. **Uhrenhalter (optional):** In `organizer.scad` die gewünschte Fin-Reihe
   wählen (z. B. `n_slots = 8`, `watch_row = 9`; die Fächer 7 und 8 bleiben
   leer, die Standardfächer 1–6 bleiben erhalten) und die drei Teile
   `watch_galaxy`, `watch_withings`, `watch_xplora` drucken (Platte 11).
   Statt des Fins dieser Reihe die drei Halter mit dem Fuß (drei durchgehende
   Rippen + Fussplatte) voran in die Spalten 1, 3 und 5 stecken - von links
   nach rechts Galaxy, Withings, Xplora; ihre y-Position ist entlang der
   durchgehenden Rillen frei wählbar (Abstand zu Nachbar-Fins und Geräten
   beachten, zwei leere Fächer davor und dahinter). Die Fussplatten liegen
   auf dem Deck auf; die Säulen stehen aufrecht, sind leicht nach hinten
   geneigt und zeigen die offene U-Aufnahme nach vorn. Den Ladeadapter von
   oben in die U-Aufnahme setzen (Kabel nach oben, es läuft oben aus der
   Aufnahme heraus) und das Kabel zum USB-Netzteil führen. Die Uhr mit
   **geschlossenem Band** von oben über die Säule legen (Band umläuft die
   Säule wie ein Handgelenk), sodass ihre Rückseite auf dem Puck aufliegt
   und das Display nach vorn zeigt (12-6 waagerecht); die Uhr bleibt beim
   Laden ablesbar.

## Geräte einlegen

- Geräte **quer auf die lange Kante** stellen, Display nach vorn, nach hinten
  gegen den hinteren Fin lehnen. Die vordere Unterkante stützt sich an der
  Rückseite des vorderen Fins, die Rückfläche liegt auf der Oberkante des
  hinteren Fins – das Gerät steht dann dreipunktig und kann nicht umkippen.
- Neigungswinkel (bei den Standardmaßen): Smartphones ca. 12,8°, Powerbanks
  ca. 5,8° (dickere Geräte stehen steiler), Tablet ca. 12,1°.
- Die Fächer sind links und rechts offen: Geräte einfach von der Seite
  einschieben oder von oben einstellen.
- Der USB-Port sitzt seitlich am Gerät. Das Kabel wird aus dem Fach heraus,
  durch das Langloch der Netzteil-Wand geführt und von hinten in den
  Kabelhalter am Fin vor dem Fach gedrückt; es liegt dann der Länge nach im
  Ring (Kanal parallel zur Fin-Kante), und das Ende fällt vor dem Fin zum
  Port herab.

## Kabeldurchlässe

Alle sieben Öffnungen liegen in der **rechten Seitenwand** des Netzteil-
Kastens. Die Wand ist eine **ganz normale, flächige Wabenwand** wie die linke
Wand (dasselbe Muster über die ganze Fläche, 10 mm Rand; bei 45 mm Wandhöhe
drei Wabenreihen mit je 14 Zellen). Die Langlöcher liegen **waagerecht** in
einer Reihe von vorn nach hinten, **mittig in der Wandhöhe** (Mitten 22,5 mm
über der Platte), und jedes Loch hat eine **2 mm breite massive Umrandung**
(`cable_frame`): Ein um 2 mm vergrößertes Langloch (dasselbe Oval, nur breiter
und höher) liegt über die ganze Wanddicke auf dem Wabenmuster und überdeckt
die Wabenstege darunter; in der Mitte wird das eigentliche Langloch
hindurchgeschnitten. So bleibt jede der ovalen Öffnungen in der Wabenwand
klar erkennbar. Benachbarte Rahmen überlappen sich (die Löcher liegen nur
knapp 3 mm auseinander) und bilden zwischen den Löchern einen durchgehenden
Steg; über und unter den Rahmen laufen die Wabenreihen weiter, die Zellen
direkt am Rahmen werden von ihm angeschnitten. Die Langlöcher sind so groß,
dass die **Stecker** durchpassen:

| Position (von vorn) | Kabel | Langloch (breit × hoch) |
|---|---|---|
| 1–2 | USB, Powerbank (Fächer 1–2) | 14 × 8 mm |
| 3–5 | USB, Smartphone (Fächer 3–5) | 14 × 8 mm |
| 6 | USB, Tablet (Fach 6) | 14 × 8 mm |
| 7 (hinten) | Netzkabel mit **C7-Stecker** („Acht“-Kupplung) | 21 × 11 mm |

Die USB-C-Löcher reichen von 18,5 mm bis 26,5 mm über der Platte, das
Netzkabel-Loch von 17 mm bis 28 mm; zwischen den Öffnungen bleiben bei sechs
USB-Löchern ca. 3 mm Steg. Mit Rahmen reicht die Umrandung 2 mm über jedes
Loch hinaus (USB: 16,5 bis 28,5 mm, C7: 15 bis 30 mm über der Platte). Bei
anderer Wandhöhe (`psu_h_inner`) sind es entsprechend mehr oder weniger
Wabenreihen (bei 45 mm drei; 40–43 mm: zwei, 44–50 mm: drei, 51–56 mm: vier).

> Die Löcher stehen **waagerecht**, weil senkrechte (14 bzw. 21 mm hoch) in der
> 45 mm hohen Wand quer durch alle drei Wabenreihen gingen. Das Netzteil hat
> **keinen Schuko-Stecker**, sondern einen **C7-Stecker** – das Netzkabel wird
> daher mit der „Acht“-Kupplung durch das kleinere Loch geführt. Die USB-Löcher
> sind für den **USB-C-Stecker** bemessen (Stecker-Gehäuse bis ca. 11 × 6 mm
> passt liegend durch 14 × 8 mm). Passt Ihr Netzteil oder Stecker nicht, die
> Maße `usb_slot` und `c7_slot` in `organizer.scad` anpassen und die rechte
> Netzteil-Wand neu exportieren; bei 7 oder 8 USB-Löchern muss die Box tiefer
> sein (`base_d` ab 148 bzw. 163 mm).

![Netzteil-Wand mit Kabel-Löchern](img/v6_cable_wall.png)

*Netzteil-Wand rechts in Drucklage (Außenfläche unten auf dem Druckbett; bei
offenen Waben gehen die Öffnungen durch, mit Haut wird das Teil gewendet und
liegt mit der Haut unten): In dieser Draufsicht liegt das C7-Loch am linken Rand, dem
Anfang des Teils – im Zusammenbau zeigt dieser Rand nach hinten (siehe Montage,
Schritt 6).*

![Netzteil-Wände in Drucklage](img/v6_psu_walls.png)

*Die vier Netzteil-Wände in Drucklage (Platte 7): alle mit den Zapfen an der
Unterkante nach unten und den Taschen an der Oberkante nach oben und alle mit
demselben flächigen Wabenmuster (drei Reihen); bei der Kabel-Wand sind die
Langlöcher mittig und von einem massiven Rahmen umgeben – genau so werden sie
eingebaut.*

![Netzteil-Kasten](img/v6_psu.png)

### Kabelhalter an den Fins

Jeder Fin trägt an seinem rechten Ende (in Einbaulage) **oben auf seiner
Oberkante** einen Kabelhalter, der mit dem Fin zusammen gedruckt wird: ein
flacher C-förmiger Ring, der längs zum Fin sitzt – sein Kanal verläuft
parallel zur Fin-Länge, ist 12 mm lang und liegt mit seiner Unterkante
auf der Fin-Oberkante. Die **Öffnung zeigt nach oben**: Das USB-Kabel wird
von oben in den Schlitz gedrückt, die Lippen weichen auseinander, und das
Kabel schnappt in den Kanal. Es liegt dann geführt parallel zur Fin-Kante,
statt seitlich aus dem Fach zu ragen: Es kommt von rechts aus dem
Netzteil-Fach, läuft durch den Ring, und sein Ende fällt vor dem Fin zum
USB-Port des Geräts herab. Der Kanal hat einen Innendurchmesser von 4,4 mm
bei 1,2 mm Wand (Außen-Ø 6,8 mm); die Öffnung ist 4,0 mm weit – passend für
nylonumwickelte USB-Kabel mit etwa 4 mm Durchmesser.

Der Ring steht mit seiner Vorderseite bündig mit der Fin-Vorderfläche und
ragt rund 4 mm über die Fin-Rückseite hinaus; seine Oberkante liegt 5,6 mm
über der Fin-Oberkante. Ein massiver Sattel in der Blattebene füllt
die Waben unter dem Ring und verbindet ihn mit dem Blatt; am rechten
Fin-Ende läuft der Sattel als Nase 3 mm über die Stirnseite hinaus und
trägt dort den Ring mit. Der Halter beginnt 1 mm rechts neben dem Ende der
Smartphones und Powerbanks – diese Geräte reichen also nicht bis zum
Halter.

![Kabelhalter an den Fins](img/v6_holder.png)

*Die Kabelhalter sitzen am rechten Ende jedes Fins oben auf seiner
Oberkante; das dunkle Demokabel (Ø 4 mm) kommt von rechts und läuft der
Länge nach durch die Ringe.*

![Kabelhalter im Detail](img/v6_holder_detail.png)

*Detail: Der Ring sitzt auf der Fin-Oberkante, die Öffnung zeigt nach
oben; das Demokabel liegt im Kanal, der am rechten Fin-Ende über die
Stirnseite hinausragt.*

**Drucklage:** Der Halter wird mit dem Fin liegend gedruckt – das Blatt
liegt mit seinen Fussrippen und der Fussplatte auf dem Druckbett, der Ring
steht daneben mit seiner Unterseite auf dem Druckbett: Der Kanal verläuft
parallel zum Druckbett (Achse entlang der Fin-Länge), die Öffnung zeigt nach
oben, die Lippen steigen flach an – es schwebt kein Material, der Halter
braucht keine Stützen. Ring und
Sattel sind massiv (funktionales Kleinteil, ohne Waben).

**Einbauhinweis:** Alle Fins tragen den Halter an der gleichen Stelle,
auch der hohe Fin hinter einem Tablet-Fach (der Fin ist 80 mm hoch, der
Ring sitzt ebenso auf seiner Oberkante). Das Tablet ist 250 mm breit,
ragt also über die Fin-Ende hinaus und lehnt mit seiner Rückfläche an der
Oberkante des Fins hinter seinem Fach; weil es nach hinten gelehnt ist,
steigt seine Rückfläche hinter der Fin-Oberkante an. Der Halter an diesem
Fin wird deshalb automatisch rund 2 mm nach hinten versetzt und hält zur
Tablet-Rückfläche standardmäßig rund 1 mm Abstand. Der Halter am Fin
**vor** dem Tablet-Fach hält mehr als 10 mm Abstand zur Tablet-Front. Die
schmaleren Geräte enden vor dem Halter. Der Halter am hintersten Fin
bleibt ungenutzt (dahinter steht kein Gerät). Für andere Kabeldurchmesser
passt man `holder_d` an (Öffnung, Wandstärke und Lage des Rings werden
daraus berechnet).

**Grenzen:** Der Versatz wird aus dem Neigungswinkel des Tablets berechnet
(bei schmalerem Tablet-Fach steht es steiler – rund 7° bei 18 mm Fach –,
der Halter rückt dann weniger nach hinten; bei flacherem Fin steht es
flacher, der Halter rückt weiter nach hinten), die 1 mm Luft bleiben also
in weiten Grenzen erhalten. Grenzen sind sehr flache Fins hinter einem
Tablet-Fach (`fin_h_tab` unter 50 mm: das Tablet lehnt dann sehr flach,
rund 19° statt 12°) und dicke Kabel (`holder_d` über 6 mm: der Ring ragt
weiter nach hinten). Der Test `devices` prüft die Freigängigkeit aller
Geräte gegen die Fins inklusive Halter; in Zweifelsfällen `with_holder =
false` setzen.

## Uhrenhalter (optional)

Die drei Uhrenhalter sind eigene Druckteile und werden nur gebraucht, wenn
Uhren geladen bzw. aufbewahrt werden sollen; der Standard-Zusammenbau
(`watch_row = 0`) bleibt unverändert. Jeder Halter ersetzt mit **einer
Spalte des Rillenrasters** (10 × 12 mm Grundfläche: drei schmale,
durchgehende Rippen 2 × 2,9 mm, 12 mm lang in y, plus 1,2 mm Fussplatte auf
dem Deck, wie ein Fin-Fuß) einen der fünf Füße eines Fins: Drei Halter sitzen
nebeneinander in den Spalten 1, 3 und 5 (Abstand 70 mm), also **statt eines
Fins**; ihre y-Position ist entlang der durchgehenden Rillen frei wählbar
(wie bei den Fins). Die Füße halten in den durchgehenden Rillen mit
derselben Luft wie die Fin-Füße (`fit = 0.1`) und lassen sich entlang der
Rillen verschieben, um den Abstand zu den Nachbarn selbst festzulegen.

Jeder Halter ist eine **handgelenkähnliche Säule** (52 × 32 mm im Grundriss,
4 mm Eckenradius, umlaufend rund **161 mm**), um die die Uhr mit
**geschlossenem Band von oben** gelegt wird: Das Band umschließt die Säule
wie ein Handgelenk, die Uhr muss zum Auflegen nicht geöffnet werden. Die
Säule ist um **5° nach hinten geneigt** (`watch_lean = 5`): Der Puck zeigt
damit leicht nach oben, und der Adapter liegt auf seinem Taschenboden,
statt nach vorn herauszufallen. Der Aufbau (Fussrippen mit Fussplatte,
21 mm hoher Auslauf 10 × 12 → 52 × 32 mm, Säule) ist innen hohl (3,5 mm
Wand, Kammer nach oben offen) und lässt sich aufrecht **ohne Stützen**
drucken; die **Druckhöhe beträgt 99,9 mm**. Wegen der schmalen Grundfläche
ist ein **Brim** (ca. 5 mm) empfohlen. Die Puck-Mitte liegt `watch_h = 70`
mm über der Deck-Oberseite (Bereich 70–90 mm), die Säulenoberkante 97 mm
über dem Deck.

Der Ladeadapter sitzt in einer **nach vorn und oben offenen U-Aufnahme** in
der Vorderfläche der Säule: Unten folgt die Tasche dem Adapterumriss (rund
bzw. abgerundetes Rechteck), nach oben ist sie als breiter Kanal bis zur
Säulenoberkante offen. Der Adapter wird von oben eingesetzt; seine
Oberfläche steht 0,4 mm vor der Vorderfläche, sodass die Uhr mit ihrer
Rückseite auf dem Adapter aufliegt (nicht auf der Säule). Die Uhr liegt
**seitlich** (12-6 waagerecht), das Display zeigt nach vorn; das Ladekabel
läuft oben aus der offenen Aufnahme heraus.

| Halter | Uhr | Standard-Ladeadapter (recherchiert) | Aufnahme in der Vorderfläche | Adapter steht vor | Volumen |
|---|---|---|---|---|---|
| `watch_galaxy` | Galaxy Watch 7 BT (44 mm: 44,4 × 44,4 × 9,7 mm; 40 mm: 40,4 × 40,4 × 9,7 mm) | Samsung **EP-OR900**, kabelloser Schnelllader, **runder Puck Ø 29,3 × 6,8 mm**, Kabel seitlich | rund Ø 29,7 mm, 6,4 mm tief | 0,4 mm | 81,2 cm³ |
| `watch_withings` | Withings ScanWatch (Ø 42 × 13,7 mm; 38 mm: Ø 38,4 × 13,2 mm) | runder Lade-Puck **Ø 35 × 9,5 mm**, Kabel seitlich | rund Ø 35,4 mm, 9,1 mm tief | 0,4 mm | 75,3 cm³ |
| `watch_xplora` | Xplora Kidzi (48 × 41 × 14 mm) | **Magnet-Pogo-Ladekabel** (4-poliger Stecker, Kabel seitlich) – die genauen Steckermaße sind nicht öffentlich; angenommen ca. 10 × 20 × 4,5 mm | abgerundetes Rechteck 10,4 × 20,4 mm, 4,1 mm tief | 0,4 mm | 87,0 cm³ |

Die Aufnahme ist `watch_fit = 0.4` mm größer als der Adapter (0,2 mm je
Seite) und 0,4 mm flacher als der Adapter: Der Adapter steht auf dem
Taschenboden, seine Oberfläche ragt 0,4 mm über die Vorderfläche der Säule,
sodass die Uhr auf dem Adapter aufliegt und nicht auf der Säule. Durch die
5°-Neigung der Säule liegt der Puck auf seinem Taschenboden und fällt nicht
nach vorn heraus; beim Aufsetzen der Uhr drückt diese ihn zusätzlich an
seinen Platz. Beim Galaxy- und Withings-Puck wird das Kabel so gedreht,
dass es nach oben aus der offenen U-Aufnahme läuft; beim Xplora-Halter ist
die rechteckige Tasche hochkant (10,4 × 20,4 mm) und das Kabel läuft oben
heraus. Die Tasche ist bewusst großzügig für den nicht dokumentierten
Xplora-Magnetstecker; größere Stecker lassen sich in `watch_adapter()` in
`organizer.scad` einstellen.

![Uhrenhalter mit Adaptern und Uhren](img/v6_watches.png)

*Die drei Uhrenhalter (von links: Galaxy Watch 7, Withings ScanWatch, Xplora
Kidzi) mit Ladeadaptern und aufgelegten Uhren; jeder steht auf einem
Rillen-Fuß (Rippen + Fussplatte), die Säule nimmt das geschlossene Band auf,
der Puck sitzt vorn in der offenen U-Aufnahme.*

![Uhrenhalter auf der Rack-Platte](img/v6_watch_rack.png)

*Die drei Uhrenhalter in der hintersten Fin-Reihe der Rack-Platte (Demo);
die Füße stecken in den Spalten 1, 3 und 5, die Säulen ragen über die
Rack-Platte nach hinten und oben.*

**Platzbedarf:** Die Säulen (52 mm breit, 32 mm tief; mit 5°-Neigung und
aufgelegter Uhr vorn rund 26 mm vor der Fussmitte) brauchen rings um die
Fin-Reihe Platz. Das Modell prüft per `assert`, dass **zwei Fächer davor und
zwei dahinter leer** sind (`slot = "none"`; am vorderen oder hinteren Rand
entfallen die nicht vorhandenen Fächer). Für die hinterste Reihe genügen
zwei leere Fächer am Ende, z. B. `n_slots = 8`, `watch_row = 9`, `base_d = 220`
(Standardfächer 1–6 bleiben, Fächer 7–8 sind leer; Rack-Tiefe dann 206,2 mm).
In der hintersten Reihe ragt die Säule waagerecht bis etwa 174 mm nach
hinten (rund 14 mm über die Rack-Platte hinaus; im Beispiel `watch_row = 9`
mit Rack-Tiefe 206,2 mm bis etwa 220 mm). Die Säulenoberkante liegt bei
251 mm (Puck-Mitte 224 mm), mit aufgelegten Uhren bzw. Band je nach Modell
bis etwa 255 mm.

## Ansichten

| | |
|---|---|
| ![Frontansicht](img/v6_front.png) | ![Seitenansicht](img/v6_side.png) |
| ![Draufsicht](img/v6_top.png) | ![Schnitt](img/v6_cut.png) |

![Schubladen-Ebene](img/v6_drawer_level.png)

## Parametrisches Modell (MakerWorld)

`organizer.scad` ist ein selbstständiges OpenSCAD-Modell ohne `include`s und
folgt den Regeln des MakerWorld „Parametric Model Maker“ (PMM): Alle
Stellparameter stehen in Customizer-Abschnitten mit Beschreibung,
Auswahlliste oder Wertebereich. Dasselbe gilt für den OpenSCAD-Customizer
(OpenSCAD: Menü „Window → Customizer“).

**Benutzung auf MakerWorld:**

1. Parameter einstellen – die Vorschau zeigt den Zusammenbau mit den Geräten.
2. Unter **Ausgabe → Teil** das gewünschte Druckteil wählen und die STL-Datei
   herunterladen; dann das nächste Teil. Welche Teile in welcher Stückzahl
   nötig sind, steht in der Stückliste unten.
3. „Zusammenbau“ und die Übersichten (alle Teile, Rack, Netzteil-Kasten,
   Schubladen-Kasten, Schublade) sind nur Vorschauen – nicht drucken.
4. **Druckprofil (3MF):** MakerWorld verlangt zusätzlich ein Bambu-Studio-Projekt
   als Druckprofil. Öffnen Sie `plates/smartphone-organizer_v6.5.3mf` in Bambu Studio,
   prüfen Sie Drucker, Filament und Prozess (hinterlegt: P1S 0.4, PLA Basic,
   0.20 mm Standard), slicen Sie alle elf Platten und speichern Sie das Projekt
   (Datei → Projekt speichern). Die gespeicherte Datei laden Sie bei MakerWorld
   als Druckprofil hoch.

**Die elf Parametergruppen:**

| Gruppe | Parameter | Standard |
|---|---|---|
| 1. Anzahl und Art der Gerätehalterungen | `n_slots` (1–8) und je Fach `slot_1` … `slot_8` (leer, Powerbank, Smartphone, Tablet) | 6 Fächer: Powerbank, Powerbank, Smartphone, Smartphone, Smartphone, Tablet |
| 2. Anzahl und Höhe der Schubladen | `drawer_levels` (1–4), `drawer_h` (60–160 mm) | 1 Ebene, 100 mm |
| 3. Höhe des Netzteil-Fachs | `psu_h_inner` (Innenhöhe, 40–120 mm) | 45 mm |
| 4. Anzahl der USB-Löcher | `n_usb` (0–8), `with_c7` (Loch für das Netzkabel) | 6, ja |
| 5. Art der Wände | `wall_style`: massiv, Waben mit Haut, Waben offen; `hex_plate` (Waben auch in den Platten) | Waben offen, ja |
| 6. Schubladen mit Rollen oder ohne | `with_rollers` | ja |
| 7. Schubladen mit Ausziehsperre oder ohne | `with_stop` (auch ohne Rollen möglich) | ja |
| 8. Kabelhalter an den Fins oder ohne | `with_holder` | ja |
| 9. Durchmesser der Kabelhalter | `holder_d` (3–8 mm) | 4,4 mm |
| 10. Uhrenhalter | `watch_h` (Höhe der Puck-Mitte über dem Deck, 70–90 mm), `watch_fit` (Taschenluft, 0,2–1 mm), `watch_row` (Fin-Reihe, 0 = nicht montiert, 1 … `n_slots`+1); die Säule ist fest um 5° nach hinten geneigt (`watch_lean`) | 70 mm, 0,4 mm, 0 |
| 11. Breite der Box | `base_w` (160–250 mm), `base_d` (Tiefe, 145–220 mm) | 210 × 145 mm |

Dazu kommen unter **Erweitert** die Steck-Luft (`fit_tenon` für Zapfen,
Taschen und Löcher, `fit` für Fins, Schublade und Rollen), Wandstärke,
Plattenrand und -dicke, Fin-Stärke und -Höhen, Fachbreiten, Rundungen,
Wabenmaße und die Gerätemaße (inkl. Hülle). Alles andere – Zapfen, Taschen,
Löcher, Fin-Fuß, Rollen, Schiene, Anschlagblock, Kabel-Löcher, Kabelhalter – wird
daraus berechnet und bleibt steckkompatibel.

**Was automatisch mitgerechnet wird:**

- **Fächer und Fins:** Es gibt immer `n_slots + 1` Fins. Hinter einem
  Tablet-Fach steht ein hoher Fin (`fin_h_tab`, Standard 80 mm) mit dem
  Kabelhalter an gleicher Stelle wie an den Standard-Fins – auch mitten in
  der Reihe; alle anderen Fins sind Standard-Fins (`fin_h`, Standard 40 mm).
  Jeder Fin trägt den Halter oben auf seiner Oberkante am rechten Ende.
  Tablet-Fächer sind 25 mm tief, alle anderen 20 mm (`slot_tab`, `slot_ph`).
- **Neigungswinkel:** Jedes Gerät lehnt mit seiner Rückfläche auf der
  Oberkante des Fins hinter seinem Fach; der Winkel folgt aus Fachbreite,
  Geräte-Dicke und Fin-Höhe (je dicker das Gerät, desto aufrechter).
- **Kabel-Löcher:** Die `n_usb` USB-C-Langlöcher (14 × 8 mm) und das
  C7-Loch (21 × 11 mm) werden gleichmäßig zwischen den Ausklinkungen der
  rechten Netzteil-Wand verteilt und mittig (Mitte 22,5 mm über der Platte)
  mit einer 2 mm breiten massiven Umrandung in das volle Wabenmuster der Wand
  gesetzt (wie die linke Wand; der Rahmen überdeckt die Wabenstege, keine
  Zelle wird ausgelassen).
- **Schublade:** Korpushöhe, Blende und Griff folgen `drawer_h`. Schienen
  werden bei Rollen oder Auszugssperre mitgedruckt, Anschlagblöcke und
  Fanglaschen nur bei Auszugssperre; ohne Rollen beginnt der Anschlagblock
  an der Platten-Oberseite.
- **Kabelhalter:** Öffnungsweite (Durchmesser − 0,4 mm), Wandstärke und Lage
  des Rings folgen `holder_d` und der Fin-Höhe: Der Ring sitzt längs oben auf
  der Fin-Oberkante, seine Kanalunterkante auf der Oberkante, sein linkes
  Ende 1 mm rechts neben dem Ende der Smartphones und Powerbanks, seine
  Vorderseite bündig mit der Fin-Vorderfläche. Alle Fins tragen den Halter
  an gleicher Stelle, auch der hohe Fin hinter einem Tablet-Fach; dort wird
  der Versatz nach hinten aus der Neigung des Tablets berechnet (Standard
  rund 2 mm), sodass das Tablet mit seiner Rückfläche rund 1 mm Abstand
  hält (siehe Einbauhinweis).
- **Rillenraster der Rack-Platte:** In die obere Schicht werden **5 Spalten
  × 3 schmale Rillen** (je 2,1 mm breit, 3 mm tief, zusammen 15 Rillen)
  geschnitten; jede Rille läuft **durchgehend von vorn nach hinten**
  (y = `rim_w` = 3 mm bis y = `rack_d` − `rack_t`/2 = 157,4 mm), ohne
  Unterbrechung. Die untere Schicht bleibt als Wabenschicht (unter den
  durchgehenden Rillenstreifen und Zapfen 1,5 mm massiv) erhalten. Die Fins
  und Uhrenhalter tragen dazu passend 5 Spalten mit je 3 durchgehenden
  Rippen (2 mm breit, 12 mm lang in y, 2,9 mm hoch) und eine Fussplatte
  10 × 12 × 1,2 mm. Fins und Uhrenhalter lassen sich entlang der Rillen an
  jede y-Position stecken (Abstand zwischen den Fins frei wählbar); die
  Vorschau zeigt sie weiter auf dem bisherigen Raster (`fyr(i)`).
- **Uhrenhalter:** Die drei Halter sind eigene Druckteile (`watch_galaxy`,
  `watch_withings`, `watch_xplora`) und werden nur über `watch_row` in eine
  Fin-Reihe gesetzt (0, 2 und 4 = Spalten 1, 3 und 5). Fuss (eine Spalte mit
  3 Rippen + Fussplatte), Auslauf 10 × 12 → 52 × 32 mm, Säule (52 × 32 mm,
  5° nach hinten geneigt, 3,5 mm Wand mit nach oben offener Hohlkammer) und
  die U-Aufnahme folgen `watch_h`, `watch_col_w`, `watch_col_d`, `watch_col_r`,
  `watch_col_top` und `watch_lean`; die Aufnahmegrößen kommen aus
  `watch_adapter()` + `watch_fit`. Das Modell bricht mit einer Meldung ab,
  wenn die Reihe keinen Platz hat (zwei leere Fächer davor und zwei dahinter,
  bei `base_w` zu eng), `watch_h` außerhalb 70–90 mm liegt oder die Säule für
  Aufnahme bzw. Hohlkammer zu schmal/flach ist. `watch_row = 0` lässt den
  Zusammenbau unverändert; für die Vorschau werden Adapter und Uhren als
  Demokörper mitgezeichnet (`show_devices`).
- **Box:** Rack-Platte, Fins, Wände, Blende und Schublade folgen der
  Breite; die Rollen und der Auszug folgen der Tiefe. Die Rack-Platte ist
  immer `n_slots`-abhängig tief (Standard 160,4 mm, „Rack-Tiefe“ in der
  OpenSCAD-Konsole; die Fin-Blätter enden bei 148,3 mm, der 12 mm tiefe
  Fussstreifen reicht bis 157,4 mm, die gerundete Deckfläche bis 160,4 mm) –
  bei mehr Fächern ggf. `base_d` erhöhen, sonst ragt sie hinten über die Box
  (wie im Standard um 15,4 mm). Für das Uhrenhalter-Beispiel `n_slots = 8`,
  `watch_row = 9` ist die Rack-Tiefe 206,2 mm (mit `base_d = 220` passt die
  Box dazu).

**Stückliste für die Standardeinstellung** (26 Teile, 878,3 cm³; dazu optional drei Uhrenhalter mit 243,5 cm³):

| Teil (Ausgabe → Teil) | Anzahl |
|---|---|
| Bodenplatte (unterste Platte, nur Taschen) | 1 |
| Platte (Netzteil-Fach, obere Schubladen-Ebenen) | 1 |
| Rack-Platte | 1 |
| Rückwand Schubladen-Kasten | 1 |
| Seitenwand Schubladen-Kasten links | 1 |
| Seitenwand Schubladen-Kasten rechts (Spiegelbild) | 1 |
| Netzteil-Wand vorn und hinten | 2 |
| Netzteil-Wand links | 1 |
| Netzteil-Wand rechts mit Kabel-Löchern | 1 |
| Fin Standard | 6 |
| Fin hinter Tablet-Fach (hoch) | 1 |
| Blende der Schublade | 1 |
| Boden der Schublade | 1 |
| Seitenwand der Schublade links | 1 |
| Seitenwand der Schublade rechts (Spiegelbild) | 1 |
| Rückwand der Schublade | 1 |
| Rolle | 4 |
| Uhrenhalter Galaxy Watch 7 (optional, Platte 11) | 1 |
| Uhrenhalter Withings ScanWatch (optional, Platte 11) | 1 |
| Uhrenhalter Xplora Kidzi (optional, Platte 11) | 1 |

Die Stückliste der aktuellen Einstellung gibt das Modell in der
OpenSCAD-Konsole aus (`echo`). Ungültige Kombinationen bricht das Modell
mit einer deutschen Meldung ab (`assert`), z. B. zu viele Kabel-Löcher
für die Wandlänge, ein zu niedriges Netzteil-Fach für die Kabel-Löcher oder
eine zu schmale Box.

## Dateien

| Datei | Inhalt |
|---|---|
| `organizer.scad` | Parametrisches Modell (`part = "assembly"` oder ein Teilname, siehe unten) |
| `export_stl.ps1` | Exportiert die STLs aus `organizer.scad` (20 Druckteile: 17 Standardteile + 3 optionale Uhrenhalter) |
| `make_3mf.ps1` | Erzeugt die Bambu-Studio-Platten und das Gesamtprojekt aus den STLs |
| `render_images.ps1` | Rendert die Bilder für die Anleitung |
| `joint_detail.scad` | Detail-Ansichten der Steckverbindungen (wird von `render_images.ps1` verwendet) |
| `tests/` | Prüfskripte für die Steckverbindungen und Netze: `run_tests.ps1` (alle Stecktests), `joint_test.scad` (Testdefinitionen), `measure_stl.ps1` (Volumen/Maße einer STL), `stlcheck.ps1` (Netz-Analyse: geschlossen, verwindet, Volumen), `bbscheck.ps1` (Nachbildung der Bambu-Studio-Prüfung „Umgekehrte Flächen“, `-F32` für 3MF-Platten) |
| `.github/workflows/release.yml` | GitHub-Actions-Workflow: erstellt per release-please Releases und baut dabei STLs, 3MF-Platten und Bilder |
| `release-please-config.json`, `.release-please-manifest.json`, `version.txt` | Release-Konfiguration (Versionierung und Changelog) |

Die erzeugten Dateien liegen **nicht** im Repository, sondern werden bei jedem
Release vom Workflow `.github/workflows/release.yml` aus den Quellen gebaut und
als ZIP-Dateien an das GitHub-Release angehängt:

| Release-Anhang | Inhalt |
|---|---|
| `smartphone-organizer_<tag>_stl.zip` | Exportierte Einzelteile (`stl/*.stl`, 20 Dateien, Druckausrichtung) |
| `smartphone-organizer_<tag>_plates.zip` | Druckfertige Platten für Bambu Studio (`plates/plate_1…11.3mf`) und Gesamtprojekt `smartphone-organizer_v6.5.3mf` (alle Platten, Druckprofil für MakerWorld) |
| `smartphone-organizer_<tag>_images.zip` | Renderings der Anleitung (`img/v6_*.png`) |

Die Versionsnummern vergibt [release-please](https://github.com/googleapis/release-please)
nach Conventional Commits (`feat:`, `fix:`, `chore:` …): Commits auf `main`
öffnen bzw. aktualisieren einen Release-PR; erst dessen Merge legt Tag und
Release an und stößt den Build an. Die Vorversionen (`archive/`) sind nur lokal
im Arbeitsordner abgelegt und nicht Teil des Repositorys.
### Wichtige Parameter (`organizer.scad`)

Alle Stellparameter stehen in Customizer-Abschnitten; die Beschreibung steht
je als Kommentar über dem Parameter (dient im Customizer und auf MakerWorld
als Beschriftung).

| Abschnitt | Parameter | Standard | Bedeutung |
|---|---|---|---|
| Ausgabe | `part` | `"assembly"` | Ausgabe (Auswahlliste): Zusammenbau (Vorschau), Übersichten (`layout`, `rack_only`, `psu_only`, `drawer_level_only`, `drawer_exploded`) und die 20 Druckteile `base_plate` (Bodenplatte, nur Taschen), `plate`, `rack_plate`, `wall_back`, `wall_side`, `wall_side_r`, `psu_wall_fb`, `psu_wall_side`, `psu_wall_cable`, `fin`, `fin_rear`, `watch_galaxy`, `watch_withings`, `watch_xplora`, `drawer_front`, `drawer_bottom`, `drawer_side`, `drawer_side_r`, `drawer_back`, `roller` |
| Ausgabe | `show_devices` | `true` | Geräte im Zusammenbau anzeigen (Vorschau) |
| Gerätehalterungen | `n_slots` | 6 | Anzahl der Fächer (1–8); jedes Fach hat vor und hinter sich einen Fin |
| Gerätehalterungen | `slot_1` … `slot_8` | pbank, pbank, phone, phone, phone, tablet, none, none | Gerät je Fach: `pbank` (Powerbank), `phone` (Smartphone), `tablet`, `none` (leeres Fach). Nur die ersten `n_slots` Fächer zählen |
| Schubladen | `drawer_levels` | 1 | Anzahl Schubladen-Ebenen (Platte, 3 Wände, Schublade je Ebene), stapelbar (1–4); nur die unterste Ebene steht auf der Bodenplatte |
| Schubladen | `drawer_h` | 100 | Höhe einer Schubladen-Ebene inkl. Bodenplatte (60–160 mm) |
| Schubladen | `with_rollers` | `true` | Schublade auf vier Rollen in Gabeln, mit Schienen. `false` = gleitende Schublade (ohne Gabeln) |
| Schubladen | `with_stop` | `true` | Auszugssperre: Fanglaschen am Boden, Anschlagblöcke und Schienen an den Kastenwänden (auch ohne Rollen) |
| Netzteil-Fach | `psu_h_inner` | 45 | Innenhöhe des Netzteil-Fachs (40–120 mm); alle vier Netzteil-Wände tragen dasselbe flächige Wabenmuster (ab 45 mm drei Reihen; die Kabel-Wand mit den mittigen, 2 mm umrandeten Langlöchern) |
| Kabeldurchlässe | `n_usb` | 6 | Anzahl der USB-Langlöcher in der rechten Netzteil-Wand (0–8) |
| Kabeldurchlässe | `with_c7` | `true` | Loch für das Netzkabel (C7-Stecker) |
| Wände | `wall_style` | `"honeycomb_open"` | `solid` = massiv, `honeycomb_skin` = Waben mit Haut, `honeycomb_open` = Waben offen |
| Wände | `hex_plate` | `true` | Waben auch in den Bodenplatten. `false` = geschlossene Böden |
| Kabelhalter | `with_holder` | `true` | Kabelhalter an den Fins mitdrucken |
| Kabelhalter | `holder_d` | 4.4 | Innendurchmesser der Kabelhalter (3–8 mm); Öffnung (Durchmesser − 0,4 mm), Wandstärke und Lage des Rings werden daraus berechnet |
| Uhrenhalter | `watch_h` | 70 | Höhe der Puck-Mitte über der Deck-Oberseite (70–90 mm); die Uhr mit geschlossenem Band wird von oben über die 97 mm über dem Deck endende Säule gelegt. Die Säule ist fest um 5° nach hinten geneigt (`watch_lean = 5`) |
| Uhrenhalter | `watch_fit` | 0.4 | Luft in der Ladeadapter-Aufnahme (0,2–1 mm; 0,4 = 0,2 mm je Seite) |
| Uhrenhalter | `watch_row` | 0 | Fin-Reihe, in der die drei Uhrenhalter statt des Fins sitzen (1 = vorn … `n_slots`+1 = hinten; 0 = nicht montiert). Zwei Fächer davor und zwei dahinter müssen leer sein (`slot = "none"`), Beispiel `n_slots = 8`, `watch_row = 9` |
| Box | `base_w`, `base_d` | 210, 145 | Breite (160–250 mm, passt auf das 256-mm-Druckbett) und Tiefe (145–220 mm) der Box; die Rack-Platte braucht ihre Rack-Tiefe (Konsole; Standard 160,4 mm), bei mehr Fächern ggf. `base_d` erhöhen |
| Erweitert | `fit`, `fit_tenon` | 0.1, 0.1 | Steck-Luft je Seite: `fit` für Fin-Rillen, Schubladen-Nut und Rollen-Nabe (Rille = Rippe + `fit`), `fit_tenon` für Zapfen, Taschen und Platten-Löcher (Tasche = Zapfen + `fit_tenon`); bei strammem Sitz erhöhen, bei lockerem Sitz verringern |
| Erweitert | `wall`, `rim_w`, `plate_t` | 5, 3, 3 | Wandstärke der Kästen, Plattenrand (die Zapfenpositionen liegen darin), Dicke der Platten (Rack-Platte: 2 × `plate_t`); die Bodenplatte ist fest 7 mm dick. Die Zapfen aller Wände und der Rack-Platte sind `deck_tenon_w = max(1,2; min(3; wall − 1,6))` breit, die Taschen und Platten-Löcher `deck_pocket_w = deck_tenon_w + fit_tenon`; so behalten die geschlossenen Taschen in jeder Wandstärke rundum Material |
| Erweitert | `fin_t`, `fin_h`, `fin_h_tab` | 2.9, 40, 80 | Fin-Stärke, Höhe der Standard-Fins, Höhe der Fins hinter einem Tablet-Fach |
| Erweitert | `slot_ph`, `slot_tab` | 20, 25 | Fachbreite Smartphone/Powerbank, Fachbreite Tablet |
| Erweitert | `round_edges`, `corner_r` | `true`, 4 | Nur Außenkanten runden (`false` = alle Kanten scharf); Ecken-Radius der Platten und der Blende |
| Erweitert | `hex_c`, `hex_t`, `hex_border`, `hex_skin` | 6, 1.7, 10, 0.2 | Zellweite, Stegbreite (4 Perimeter), massiver Rand, Dicke der Waben-Haut |
| Erweitert | `phone`, `pbank`, `tablet` | [146,70,11], [140,70,16], [250,160,8] | Gerätemaße mit Hülle: [Länge, Höhe (steht hoch), Dicke] |
| (versteckt) | `cut_y`, `explode` | 0, 0 | Schnittansicht bzw. Explosionszeichnung (Vorschau) |

Berechnet werden daraus unter anderem: Zapfen, Taschen und Platten-Löcher
(`tenon_*`, `notch_h`, `pocket_h`, `grip`, `deck_tenon_w`,
`deck_pocket_w`), Fin-Füße und Rillen (`fin_tabs`, `fin_tab_l`, `fin_tab_gap`,
`fin_foot_d`, `fin_ribs`, `fin_rib_w`, `fin_rib_gap`, `fin_rib_x`,
`fin_rib_embed`, `fin_rib_inset`, `fin_flange_t`, `fin_foot_h`, `fin_base_h`,
`tab_h`/`rack_t`, `fin_sh`, `rack_groove_y0`/`rack_groove_y1`, `rack_grooves`), Fin-Rundungen
(`fin_r`, `fin_er`), die massiven Zonen der Fins (`fin_foot`, `fin_cap`),
Rollen, Nabe, Pilzkopf und Gabeln (`roller_*`, `hub_*`, `cap_*`, `fork_*`),
Blende und Griff (`panel_*`, `handle_*`), Schiene und Auszugssperre (`rail_*`,
`stop_*`, `catch_*`), die Kabel-Löcher (`usb_slot`, `c7_slot`), der
Kabelhalter (`fin_holder_*`) und die Uhrenhalter (`watch_col_*`, `watch_lean`,
`watch_*`).

Prüfskripte und Detailansichten laden das Modell per `include` mit
`no_output = 1` und können so jeden Parameter per `-D` übersteuern
(Variantentests, siehe unten).
### Neu erzeugen

```powershell
# Alle STLs exportieren (oder nur einzelne Teile)
pwsh -File .\export_stl.ps1
pwsh -File .\export_stl.ps1 -Parts fin,fin_rear,rack_plate
pwsh -File .\export_stl.ps1 -Parts watch_galaxy,watch_withings,watch_xplora
pwsh -File .\export_stl.ps1 -Solid                  # massive Variante ohne Waben

# Platten-3MFs erzeugen
pwsh -File .\make_3mf.ps1                           # optional: -Open öffnet Bambu Studio
pwsh -File .\make_3mf.ps1 -DrawerLevels 2

# Bilder rendern
pwsh -File .\render_images.ps1

# Steckverbindungen prüfen (alle Tests parallel, dauert einige Minuten;
# Kollisionstests müssen "LEER (ok)" melden)
pwsh -File .\tests\run_tests.ps1
pwsh -File .\tests\run_tests.ps1 -Tests devices,fins,engage_fin,holder_cable -Variant 'n_slots=4,slot_3="tablet",n_usb=4' -Tag _var
                  # Variante: Modellparameter per -D übersteuern (alle Parameter aus organizer.scad)

# Netze prüfen: geschlossen, konsistent verwindet, Volumen (je STL)
Get-ChildItem .\stl\*.stl | ForEach-Object { .\tests\stlcheck.ps1 $_.FullName }

# Bambu-Studio-Warnung "Umgekehrte Flächen" vorab prüfen (Nachbildung der
# Prüfung, je Platte; muss "ERGEBNIS: ok" melden)
1..11 | ForEach-Object { .\tests\bbscheck.ps1 -F32 ".\plates\plate_$_.3mf" }
```

OpenSCAD muss im Suchpfad liegen oder per `-OpenScad` angegeben werden. Erstellt und geprüft mit OpenSCAD 2026.11 (Standard-Backend Manifold; die STL-Dateien in `stl/` und die Platten wurden damit erzeugt, `export_stl.ps1` wählt je Teil das Backend). Das Modell läuft auch mit OpenSCAD 2021.01 (dort Standard-Backend CGAL, langsamer); alle 20 Druckteile exportieren dort ebenfalls ohne Warnung, nur die reine Zusammenbau-Vorschau (`assembly`) meldet dann ggf. den CGAL-Hinweis „may not be a valid 2-manifold“ – das betrifft allein die Vorschau, nicht die Druckteile.

## Hinweis: Bambu Studio-Warnung „Umgekehrte Flächen erkannt“

Bambu Studio (Version 2.9) prüft jedes Netzhüllen-Modell (Mesh) beim Laden mit
Strahlen von außen: Es zählt, wo ein Strahl das Mesh betritt und verlässt, und
meldet „Umgekehrte Flächen erkannt“, wenn er eine Rückseite zuerst trifft. Diese
Prüfung rechnet mit einfach genauen Koordinaten (float32). Bei den v4.0-Platten
lief ein Strahl genau entlang der Mittelebene der Platte und traf die gerundete
Außenkante **exakt auf einer Kantenlinie** des 12-Eck-Rohrs der Rundung. Durch
die Rundung auf float32 rutschte der Strahl an dieser Ecke vorbei, der erste
Treffer war dann eine Wabenwand von innen – eine falsche Meldung, das Mesh war
in Ordnung (geschlossen, konsistent verwindet, keine offenen Kanten).

v4.1 vermeidet das an der Wurzel: Die Rundungsrohre sind um 15° gedreht, sodass
der Strahl eine **Fläche** (nicht eine Kante) trifft, und der Boden der
Wand-Ausklinkungen liegt 0,3 mm neben der Mittelebene. Alle Platten wurden mit
einer Nachbildung der Prüfung (float32) kontrolliert: keine Rückseiten-Meldung mehr.

Sollte Bambu Studio die Warnung trotzdem zeigen: **nicht auf „Reparieren“ klicken** –
das Mesh ist druckfertig; die Reparatur kann die Steckmaße verändern. Einfach
slicen und drucken. Die Prüfung ist in Bambu Studio neu und wird dort
weiterentwickelt (GitHub-Issue bambilab/BambuStudio #13526).

## Drucktips

- Alle Teile mit der flachen Seite auf dem Druckbett drucken – so liegen sie
  schon in den Platten. Zapfen, Taschen, Löcher und Rillen liegen dann in der
  Druckebene und brauchen keine Stützen; die Rundungen laufen mit 45° an, was
  der Drucker ohne Stützen druckt.
- **Waben offen (Standard):** Die Öffnungen gehen durch das ganze Teil; die
  Wabenstege stehen beim Druck senkrecht auf dem Druckbett, nichts wird über
  offene Zellen überbrückt. **Rack-Platte:** Sie wird gewendet gedruckt
  (Zapfen nach oben, Rillen unten auf dem Bett); die 15 durchgehenden,
  2,1 mm breiten Rillen werden am oberen Ende der 3-mm-Rillenschicht von der
  soliden Wabenschicht mit langen, geraden Brücken geschlossen (2,1 mm
  Spannweite, ohne Stützen), darüber stehen die Wabenstege der unteren
  Schicht. Bei `wall_style =
  "honeycomb_skin"` liegt die Haut bei den Teilen ohne Aufbau auf der
  Innenfläche (Platten, Bodenplatte, Rack-Platte, Schubladen-Boden,
  Schubladen-Seitenwände, Netzteil-Wände links/rechts, Blende) als erste
  Schicht auf dem Druckbett; nur bei den Rückwänden, den Fins und den
  Kasten-Seitenwänden mit Schiene ist sie die letzte Schicht und überbrückt
  dabei die Wabenöffnungen (Spannweite höchstens 7 mm) – auf der P1S/X1C
  ohne besondere Einstellungen druckbar.
  Sollte die Haut dort an einzelnen Stellen durchhängen, `hex_skin` auf
  0.4 setzen (zwei Schichten). **Teile so drucken, wie die STL-Dateien und
  Platten sie ausrichten** (liegend, Dicke in Z) und nicht selbst umdrehen.
- Bei stark gequetschter erster Schicht (Elefantenfuß) die Zapfen, Fussrippen
  und Fussplatten kurz nachschleifen oder mit einem Messer leicht anfasen.
- Die **Rack-Platte** (Platte 8) ist mit 6 mm doppelt so dick wie die
  übrigen Platten und wird gewendet gedruckt; die Rillen liegen unten auf dem
  Bett. Die Zapfen aller Wände und der Rack-Platte sitzen in geschlossenen
  Taschen (nur nach oben offen) – die Taschen vor dem Einbau von Staub
  befreien.
- Die Zapfen passen mit 0,1 mm Luft je Seite in ihre Taschen (`fit_tenon`).
  Sitzt eine Verbindung zu stramm, `fit_tenon` auf 0,15 erhöhen und die
  Teile neu exportieren; wackelt sie, `fit_tenon` auf 0,05 verringern. Die
  übrigen Verbindungen (Fins, Schublade, Rollen) haben 0,1 mm Luft
  (`fit`).
- Die Fins liegen flach (Blatt 2,9 mm hoch, Fussplatte 12 mm tief, Rippen
  2,9 mm hoch) und sind in wenigen Minuten gedruckt; sie lassen sich daher
  leicht in anderen Höhen oder Stückzahlen nachdrucken, wenn sich die Geräte
  ändern.
- Die **Uhrenhalter** stehen aufrecht auf ihrer 10 × 12 mm großen Grundfläche
  (Druckhöhe 99,9 mm) und werden mit **Brim** (ca. 5 mm) gedruckt; der
  5°-Auslauf, die Säule und die nach oben offene Hohlkammer brauchen keine
  Stützen. Nach dem Druck die U-Aufnahme von Staub befreien; der Adapter
  wird von oben eingesetzt und soll mit 0,2 mm Luft je Seite von selbst
  sitzen bleiben (bei zu strammem Sitz `watch_fit` auf 0,6 erhöhen). Das
  Kabel läuft oben aus der offenen Aufnahme heraus. Steht ein Arm des Brims
  am Fuß oder an der Fussplatte, kurz mit dem Messer lösen und die Kanten
  leicht anfasen.
- Jede Ebene vor dem Stapeln auf einem flachen Tisch prüfen: Die Wände müssen
  mit ihrer Unterkante flächig auf der Platte stehen und ihre Zapfen ganz in
  den Taschen stecken, sonst steht die Ebene darüber schief.

## Änderungsprotokoll

| Version | Änderung |
|---|---|
| v6.5 | **Geschlossene Zapfen-Taschen an allen Wänden:** Wie bisher nur an den Netzteil-Wänden haben jetzt alle sieben Wände an ihrer Oberkante geschlossene Taschen für die Zapfen der Wand bzw. Rack-Platte darüber. Die Zapfen aller Wände sind `deck_tenon_w` breit (Standard 3 mm; `max(1,2; min(3; wall − 1,6))`) und mittig in der Wanddicke, die Taschen `deck_pocket_w` breit (3,1 mm) und ebenfalls mittig (bei `wall = 5` 0,95 mm Wand je Seite, bei `wall = 3` 0,75 mm); auch die Platten-Löcher und die acht blinden Taschen der Bodenplatte sind nur noch 3,1 mm breit und mittig. Die Rack-Platte behält ihre schmalen Zapfen. Die Wände bleiben an Außen- und Innenfläche geschlossen (nur nach oben offen). Volumina: Bodenplatte 117,4 → **118,5 cm³**, Platte 49,8 → **50,4 cm³**, Rückwand Kasten 60,6 → **60,5 cm³**, Kasten-Seitenwände je 49,0 → **48,9 cm³**, Netzteil-Wände vorn/hinten 34,2 → **34,0 cm³**, links 23,9 → **23,7 cm³**, rechts (Kabel) 23,5 → **23,2 cm³**; Standard 877,8 → **878,3 cm³** (ungerundet 878,26 cm³), mit Uhrenhaltern 1121,3 → **1121,8 cm³** (ungerundet 1121,79 cm³). Test `pocket_closed` prüft jetzt alle sechs Wandtypen an beiden Wandflächen (0,1 cm³); alle **29 Tests** und Varianten (`wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`, `n_slots = 8, watch_row = 9`) bestanden, ebenso OpenSCAD 2021.01. **20 STL-Dateien**, **11 Platten**, **12 3MF-Dateien** (Gesamtprojekt `smartphone-organizer_v6.5.3mf`). |
| v6.4 | **Uhrenhalter für geschlossene Bänder – Band um die Säule, Puck vorn:** Die drei Uhrenhalter sind jetzt handgelenkähnliche Säulen (52 × 32 mm, Eckenradius 4 mm, umlaufend rund 161 mm), um die die Uhr mit **geschlossenem Band von oben** gelegt wird; die Uhr muss nicht mehr geöffnet werden. Der Ladeadapter sitzt in einer **nach vorn und oben offenen U-Aufnahme** in der Vorderfläche (von oben einsetzbar, Kabel läuft oben heraus), die Uhr liegt **seitlich** (12-6 waagerecht) mit der Rückseite auf dem Puck, das Display zeigt nach vorn. Die Säule ist 5° nach hinten geneigt (Puck zeigt leicht nach oben und liegt auf dem Taschenboden), der Auslauf führt in 21 mm Höhe von 10 × 12 auf 52 × 32 mm; `watch_h = 70` mm Puck-Mitte über dem Deck, Säulenoberkante 97 mm über dem Deck, Druckhöhe 99,9 mm. Die Säule ist innen hohl (3,5 mm Wand, Kammer nach oben offen) und ohne Stützen druckbar. Bisherige Parameter `watch_tilt` und `watch_cable` entfallen. Volumina: Uhrenhalter Galaxy 30,7 → **81,2 cm³**, Withings 30,3 → **75,3 cm³**, Xplora 33,0 → **87,0 cm³** (zusammen 93,9 → **243,5 cm³**, ungerundet 243,53 cm³); Gesamtvolumen Standard 877,8 cm³ (26 Teile; ungerundet 877,88 cm³), mit Uhrenhaltern 971,8 → **1121,3 cm³** (Summe der gerundeten Einzelvolumina; ungerundet 1121,41 cm³). Tests `watch_fit`, `watch_cases`, `watch_rack`, `watch_foot` (0,6 cm³), `watch_fins`, `watch_side_by_side` und `fin_free` an die neue Geometrie angepasst; alle **29 Tests** und Varianten (`n_slots = 8, watch_row = 9`, `wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`) bestanden. **20 STL-Dateien**, **11 Platten** (Platte 11: Uhrenhalter, 99,9 mm hoch) und **12 3MF-Dateien** (Gesamtprojekt `smartphone-organizer_v6.4.3mf`). |
| v6.3 | **Durchgehende Rillen in der Rack-Platte – Fins und Uhrenhalter frei platzierbar:** Die Rillen der oberen Rillenschicht sind jetzt **15 durchgehende schmale Rillen** (5 Spalten × 3 Rillen nebeneinander, je 2,1 mm breit, 3 mm tief), die **ohne Unterbrechung von vorn nach hinten** laufen (y = `rim_w` = 3 mm bis y = `rack_d` − `rack_t`/2 = 157,4 mm). Die Fins und Uhrenhalter tragen dazu passend je Spalte **3 durchgehende Rippen** (2 mm breit, 12 mm lang in y, 2,9 mm hoch; mit `fin_rib_embed = 0,2` in der Fussplatte verankert, `fin_rib_inset = 0,02` von den Stirnkanten der Fussplatte frei) und eine Fussplatte 10 × 12 × 1,2 mm auf dem Deck. Jeder Fin und jeder Uhrenhalter lässt sich entlang der Rillen an jede y-Position stecken; der Abstand zwischen den Fins ist frei wählbar (Reibungssitz `fit = 0.1`). Die Vorschau zeigt Fin- und Uhrenhalter-Reihen weiter auf dem bisherigen Raster (`fyr(i)`), die Uhrenhalter in den Spalten 1, 3 und 5. Volumina: Rack-Platte 159,7 → **152,7 cm³** (durch die durchgehenden Rillen 7,0 cm³ leichter; die Wabenschicht ist unter den fünf durchgehenden Rillenstreifen je 1,5 mm massiv), Fin 14,3 → **14,5 cm³**, Fin hinten 23,8 → **24,0 cm³**, Uhrenhalter 30,7/30,2/32,9 → **30,7/30,3/33,0 cm³** (zusammen 93,9 cm³); Gesamtvolumen Standard 883,4 → **877,8 cm³** (26 Teile; ungerundet 877,9 cm³), mit Uhrenhaltern 977,2 → **971,8 cm³** (ungerundet 971,8 cm³). Rack-Tiefe, Wandstärken, Zapfen und Taschen bleiben unverändert. Neuer Test `fin_free` (Fin und Uhrenhalter 17,3 mm neben der ersten Standardreihe in den durchgehenden Rillen, leer); alle **29 Tests** und Varianten (`n_slots = 8, watch_row = 9`, `wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`) bestanden. **20 STL-Dateien** (alle einschalig, auch mit OpenSCAD 2021.01 exportierbar), **11 Platten** und **12 3MF-Dateien** (Gesamtprojekt `smartphone-organizer_v6.3.3mf`). Die Rack-Platte wird weiter gewendet gedruckt; die durchgehenden 2,1-mm-Rillen werden von der unteren Schicht mit langen, geraden Brücken überdeckt. |
| v6.2 | **Uhrenhalter 45° geneigt, Rillenraster auf zweischichtiger Rack-Platte, geschlossene Taschen, engerer Kabelhalter:** Die drei Uhrenhalter stehen nicht mehr senkrecht – die runde Auflage (Ø 50 mm) ist um **45° nach vorn geneigt** (`watch_tilt = 45`), die Auflage-Mitte bleibt 70 mm über dem Deck (`watch_h`, 70–90 mm), die Uhr ist beim Laden ablesbar. Der Fuss ist jetzt eine Spalte des Rillenrasters (3 Rippen 2 × 2,9 mm + Fussplatte 10 × 12 × 1,2 mm); 45°-Auslauf 10 → 18 mm, Säule 18 × 18 mm, die an der 45°-Unterseite der Scheibe endet (massiv, ohne Stützen druckbar, Druckhöhe 89,8 mm, Brim empfohlen). Der Galaxy-Watch-7-Adapter (Samsung EP-OR900) ist **rund** (Ø 29,3 × 6,8 mm, Tasche Ø 29,7 mm statt abgerundetem Quadrat). Uhrenhalter-Volumina 43,1/44,0/46,2 → **30,7/30,2/32,9 cm³** (zusammen 93,8 statt 133,3 cm³). **Rack-Platte zweischichtig:** unten 3 mm **Wabenschicht** (volle Fläche innerhalb des 10-mm-Randes, unter Rillenfeldern und Zapfen 1,5 mm massiv; Waben nach unten offen, oben durch die Rillenschicht geschlossen), darüber 3 mm **Rillenschicht** – Gesamtdicke **6 mm** (Druckhöhe mit Zapfen 9 mm). Statt der 5 quadratischen Füße/Schlitze je Fin jetzt **5 Spalten × 3 schmale Rillen hintereinander** (Rillen 10,1 × 2,1 mm, 3 mm tief, Abstand 1,5 mm; Rippen 10 × 2 mm, 2,9 mm hoch, Fussplatte 10 × 12 × 1,2 mm auf dem Deck). Rack-Tiefe 155,4 → **160,4 mm** (12 mm Fussstreifen + `rack_t/2`; 15,4 mm über die Grundfläche; Fin-Blätter enden weiter bei 148,3 mm). Volumina: Rack-Platte 82,7 → **159,7 cm³**, Fin hinten 23,7 → **23,8 cm³**, Netzteil-Wände vorn/hinten 34,1 → 34,2, links 23,8 → 23,9, rechts (Kabel) 23,3 → 23,5 cm³; Gesamtvolumen Standard 805,8 → **883,4 cm³** (ungerundet 883,7; 26 Teile), mit Uhrenhaltern **977,2 cm³** (ungerundet 977,5). **Geschlossene Taschen:** Die acht Zapfen der Rack-Platte sind nur noch **3 mm breit** (`deck_tenon_w = max(1,2; min(3; wall − 1,6))`); die vier Netzteil-Wände haben an der Oberkante **geschlossene Taschen** (10,1 × 3,1 × 3,3 mm, mittig in der Wanddicke; bei `wall = 5` 0,95 mm Wand je Seite), die die Zapfen von allen vier Seiten umfassen (nur nach oben offen) – neuer Test `pocket_closed`, `engage_rack` 0,7 cm³. **Kabelhalter:** `holder_d` 4,6 → **4,4 mm** (Öffnung 4,0 mm, Außen-Ø 6,8 mm; `holder_pad` 88,5 statt 90,2 mm³). Rack-Platte wird weiter gewendet gedruckt (Rillen unten auf dem Bett, 2,1-mm-Brücken an der Wabenschicht); die 45°-geneigte Uhrenauflage ragt in der hintersten Reihe waagerecht bis etwa 177 mm (rund 17 mm über die Rack-Platte); Höhe mit Uhren ca. 255 mm. **20 STL-Dateien**, **11 Platten** (Platte 8: Rack-Platte 9 mm hoch; Platten 9/10: Fins 12 mm hoch; Platte 11: Uhrenhalter 89,8 mm hoch) und **12 3MF-Dateien** (Gesamtprojekt `smartphone-organizer_v6.2.3mf`). Tests `watch_fit`, `watch_cases`, `watch_rack`, `watch_foot` (0,5 cm³), `watch_fins` (geneigt gegen alle übrigen Fins), `watch_side_by_side` an die neue Geometrie angepasst; alle **28 Tests** und Varianten (`n_slots = 8, watch_row = 9`, `wall = 3/4`, `plate_t = 2/5`, `wall_style = honeycomb_skin/solid`) bestanden. |
| v6.1 | **Drei optionale Uhrenhalter mit Ladeadapter-Aufnahme:** je ein Druckteil für Galaxy Watch 7 BT (`watch_galaxy`, Samsung EP-OR900, Tasche 29,7 × 29,7 × 6,4 mm), Withings ScanWatch (`watch_withings`, runder Puck Ø 35, Tasche Ø 35,4 × 9,1 mm) und Xplora Kidzi (`watch_xplora`, Magnet-Pogo-Ladekabel, Tasche 10,4 × 20,4 × 4,1 mm – Steckermaße nicht öffentlich, deshalb großzügig). Jeder Halter hat **einen quadratischen Fuß** 10 × 10 × 3 mm wie ein Fin-Fuß und steckt in einem der fünf Schlitze einer Fin-Reihe; drei Halter stehen in den Schlitzen 1, 3, 5 (Abstand 70 mm) statt des Fins. Runde Auflage Ø 50 mm, `watch_h = 70` mm über der Platte (Bereich 70–90 mm), massiv, aufrecht ohne Stützen druckbar (45°-Auslauf 10 → 18 mm, Säule, 45°-Kegel; Brim empfohlen). Der Ladeadapter wird von oben eingesetzt, steht `watch_proud = 0.4` mm über der Auflage und bleibt im Halter; das Ladekabel tritt nach hinten durch einen offenen Schlitz aus und wird im Hals auf `watch_cable` − 0,1 mm (Standard 3,4 mm) geklemmt. Neue Parameter `watch_h`, `watch_fit` (0,4), `watch_cable` (3,5), `watch_row` (0 = nicht montiert; 1 … `n_slots`+1); `assert` verlangt zwei leere Fächer davor und zwei dahinter (`slot = "none"`) sowie genug Platz zwischen den Schlitzen; Beispiel `n_slots = 8`, `watch_row = 9` (Fächer 7–8 leer, Standardfächer 1–6 bleiben). **Rack-Platte verlängert:** Sie ist jetzt 155,4 statt 148,3 mm tief, damit der 10 mm tiefe Fuß des hintersten Fins (und der Uhrenhalter) vollständig auf der Platte steht (10,4 statt 3,3 mm über die Grundfläche). Rack-Platte 79,3 → **82,7 cm³**, Gesamtvolumen Standard 802,4 → **805,8 cm³** (26 Teile; optional drei Uhrenhalter mit 43,1 + 44,0 + 46,2 = **133,3 cm³**, zusammen 939,1 cm³). **20 STL-Dateien**, **11 Platten** (Platte 11: drei Uhrenhalter, 73 mm hoch) und **12 3MF-Dateien** (Gesamtprojekt `smartphone-organizer_v6.1.3mf`). Neue Tests `watch_fit`, `watch_cases`, `watch_rack`, `watch_foot` (0,9 cm³ Füße in der Platte), `watch_fins` (gegen alle übrigen Fins inkl. hohem Tablet-Fin) und `watch_side_by_side`; alle 27 Tests und Varianten (`n_slots = 8, watch_row = 9`, `base_w = 250`, vordere/mittlere Reihe) bestanden, ebenso STL- und 3MF-Prüfung und OpenSCAD 2021.01. Neue Bilder `v6_watches`, `v6_watch_rack`; Drücke für die Uhrenhalter mit Brim. |
| v6.0.1 | **Quadratische Fin-Füße und -Schlitze:** Jeder Fin hat statt eines durchgehenden 150-mm-Fußes jetzt **fünf quadratische Füße** (je 10 × 10 mm, 3 mm hoch = Plattendicke, Abstand 25 mm) und die Rack-Platte **fünf quadratische Durchgangsschlitze** je Fin (10,1 × 10,1 mm). Die Stege zwischen den Schlitzen und die Blatt-Enden (je 8 mm) tragen das Blatt auf der Platte; die Schlitzwände halten die Füße gerade. Betrifft auch den hohen hinteren Tablet-Fin (`fin_rear`). Volumina: Rack-Platte 60,4 → 79,3 cm³, Fin 17,3 → 14,3 cm³, Fin hinten 26,7 → 23,7 cm³, Gesamtvolumen 804,4 → **802,4 cm³**. Tests `fins` und `engage_fin` sowie Varianten `base_w = 160`/`250` bestanden. |
| v6.0 | **Neues Stecksystem – Zapfen unten, Taschen oben, Platten mit Löchern:** Alle sieben Wände haben ihre Zapfen jetzt an der **Unterkante** (10 mm lang, 6 mm hoch = 3 mm Platte + 3 mm Greiftiefe, volle Wanddicke, 1 mm angefast) und ihre Taschen an der **Oberkante** (3,3 mm tief, durchgehend). Die Platten sind glatte Blätter ohne Nuten, Zapfen und Eckblöcke: Die **Platte** (Deckel der Schubladen-Ebene, Boden des Netzteil-Fachs) hat **acht durchgehende Löcher** (10,1 × 5,3 mm), durch die die Zapfen der Wände darunter in die Taschen der Wände darüber ragen; die **Bodenplatte** (unterste Platte des Stapels, jetzt 7 mm dick) hat **keine Zapfen, nur acht blinde Taschen** (6,3 mm tief) für die Zapfen des Schubladen-Kastens; die **Rack-Platte** (immer ganz oben) hat **acht Zapfen an der Unterseite** (3 mm hoch) für die Taschen der Netzteil-Wände. Führungsnuten, Schwalbenschwanz-Federn (v5.3) und Eckblöcke entfallen. Die Verbindungen halten als **Reibungssitz** mit 0,1 mm Luft je Seite (neuer Parameter `fit_tenon`, Standard 0,1); die Ebenen lassen sich ohne Werkzeug trennen. Drucklage: Alle Wände liegen mit den Zapfen an der Unterkante flach auf dem Bett (Wandkörper der Schubladen-Wände 97 mm plus 6 mm Zapfen, Druckhöhe 103 mm); bei `honeycomb_skin` werden die Teile ohne Aufbau auf der Innenfläche (Platten, Schubladen-Boden und -Seitenwände, Netzteil-Wände links/rechts, Seitenwände des Kastens ohne Schiene) dafür gewendet, damit die Haut auf dem Druckbett liegt; die Bodenplatte wird nie und die Rack-Platte immer gewendet gedruckt (Zapfen nach oben). **Netzteil-Kasten:** Innenhöhe des Netzteil-Fachs 40 → 45 mm (`psu_h_inner`, Netzteil-Ebene 43 → 48 mm); alle vier Netzteil-Wände tragen damit **drei Waben-Reihen** (Druckhöhe 51 mm). **Kabel-Löcher kleiner, mittig im Wabenmuster:** USB-Löcher 11 × 21 → **14 × 8 mm** (nur der USB-C-Stecker muss durchpassen), Netzkabel-Loch (C7) 18 × 22 → **21 × 11 mm**; die Kabel-Wand ist eine normale, flächige Wabenwand wie die linke; die Löcher liegen **waagerecht und mittig** (22,5 mm über der Platte) und haben eine **2 mm breite massive Umrandung** (ein um 2 mm vergrößertes Langloch liegt über dem vollen Wabenmuster und überdeckt die Stege), sodass jede ovale Öffnung klar erkennbar bleibt (`psu_h_inner` 40–120 mm). Volumina: Bodenplatte 47,2 → 117,4 cm³, Platte 46,0 → 49,8 cm³, Rack-Platte 69,4 → 60,4 cm³, Rückwand Kasten 57,8 → 60,6 cm³, Seitenwände Kasten je 49,8 → 49,0 cm³, Netzteil-Wand vorn/hinten je 33,6 → 34,1 cm³, links 23,2 → 23,8 cm³, rechts 17,9 → 23,3 cm³, Blende 58,9 → 59,0 cm³, Schubladen-Seitenwände je 21,4 → 21,5 cm³, Schubladen-Rückwand 28,3 → 28,4 cm³; Fins unverändert. Gesamtvolumen 730,7 → **804,4 cm³**. **Mehr Waben in Rack-Platte und Kasten-Seitenwänden:** Die Rack-Platte hat links und rechts der Fin-Schlitze jetzt gleich viele Waben (je 3 Spalten; der rechte Streifen wird als Spiegelbild des linken erzeugt und ist mit ihm identisch). Die beiden Seitenwände des Schubladen-Kastens tragen **11 statt 10 Wabenreihen**: Ihr Wabenfeld reicht bis 5 mm unter die Oberkante, die oberste Reihe liegt 85,3 mm über der Unterkante (11,7 mm Rand unter der Wand-Oberkante); Schiene, Anschlagblock und die Taschen an der Oberkante bleiben ausgespart. **Steck-Luft `fit` 0,2 → 0,1 mm** für Fin-Füße, Schubladen-Verbindungen und Rollen-Naben (Fins stehen dadurch spielfreier in den Schlitzen; die Zapfen-Verbindungen haben ihren eigenen Wert `fit_tenon`). 17 STL-Dateien, 26 Teile und 10 Platten unverändert (Platte 1: Bodenplatte, Platte 6: Platte, Platte 8: Rack-Platte mit Zapfen). Die Tests `anchor_*` sind durch `engage_base`, `engage_stack` und `engage_rack` ersetzt (Zapfenvolumen im Teil darunter: 1,8 bzw. je 1,2 cm³); alle Kollisionstests und Varianten bestanden. Neue Explosions- und Schnittbilder (Stapel, Bodenplatte, Rückwand, Platte, Rack) in der Anleitung. Erstellt und geprüft mit OpenSCAD 2026.11 (Manifold-Backend; STL-Export je Teil mit CGAL bzw. Manifold), weiter kompatibel mit OpenSCAD 2021.01. |
| v5.3 | **Schubladen-Kasten in der Bodenplatte verankert:** Neues Druckteil „Bodenplatte mit Zapfen“ (`base_plate`, unterste Platte des Stapels) mit zwei Zapfen (10 × 5,3 × 4 mm über dem Nutboden, oben 1 mm angefast) in der hinteren Nut für die Taschen der Rückwand und zwei Führungsnuten mit Schwalbenschwanz-Profil (45°-Flanken, Öffnung 1,8 mm, 1,1 mm tief, 0,9 mm Plattenboden bleiben) unter dem Boden der Seitennuten. Die Seitenwände des Kastens (`wall_side`/`wall_side_r`) haben an der Unterkante eine Schwalbenschwanz-Feder (1 mm hoch, Steg 1,6 mm, Fuß 3,6 mm breit, 133,5 mm lang, an den Taschen unterbrochen), die von vorn in die Führungsnut geschoben wird; die Lippen der Nut greifen über den Fuß und sichern gegen Abheben – die ganze Station lässt sich an den Seitenwänden hochheben (vorher stand der Kasten nur in der Nut). Die Platte des Netzteil-Fachs und die Platten weiterer Schubladen-Ebenen bleiben Platten ohne Zapfen (jetzt ebenfalls mit Führungsnuten), die Zapfen aller Wände stehen weiterhin nur oben. Bodenplatte 46,7 → 47,2 cm³, Platte 46,7 → 46,0 cm³, Seitenwände des Kastens je 49,5 → 49,8 cm³; Gesamtvolumen 730,4 → 730,7 cm³. 17 statt 16 STL-Dateien (26 Teile unverändert), Platte 1 enthält die Bodenplatte mit Zapfen, Platte 6 die Platte des Netzteil-Fachs. Neue Tests `anchor_base`, `anchor_side` und `anchor_upper` (Seitenwände 0,5 mm angehoben: je 90,5 mm³ Feder hinter den Lippen der Nut) und `anchor_back` (Rückwand nur auf den Zapfen, leer). Neue Schnittbilder (ganzer Stapel, Bodenplatte, Führung, Rückwand, Platte, Rack, Schublade) und Stapelreihenfolge in der Anleitung. |
| v5.2 | **Kabelhalter oben auf den Fins:** Der mitgedruckte Kabelhalter jedes Fins sitzt jetzt oben auf der Fin-Oberkante (längs zum Fin, Kanal 12 mm lang, Kanalunterkante auf der Oberkante, Öffnung nach oben – das USB-Kabel wird von oben eingelegt). Ein Sattel in der Blattebene verbindet den Ring mit dem Blatt und läuft als Nase 3 mm über die Fin-Stirnseite; der Ring steht vorn bündig mit der Fin-Vorderfläche und ragt rund 4 mm nach hinten und rund 6 mm über die Oberkante. Hinter einem Tablet-Fach wird der Halter aus der Neigung des Tablets berechnet und nach hinten versetzt (Standard 2,0 mm), sodass das Tablet rund 1 mm Abstand hält (vorher 3 mm mit festem Ring unter der Oberkante). Fin 17,6 → 17,3 cm³ (169 × 48,8 × 10 mm statt 169 × 43 × 10 mm), Fin hinten 27,7 → 26,7 cm³ (169 × 88,8 × 10 mm statt 169 × 83 × 10 mm). **Schublade nur gesteckt:** Der Boden hat eine Feder an der Vorderkante (2,8 mm in der Blende), die Blende eine zusätzliche waagrechte Tasche an ihrer Unterkante; die Taschen der Blende sind 3 mm tief (vorher 2,2 mm), die Seitenwände dadurch 0,8 mm länger. **Griff scharfkantig an der Blende:** Die Griffleiste tritt mit voller Breite scharf aus der Blendenfläche aus, nur Vorderseite und Enden sind gerundet. **Waben offen als Standard:** `wall_style = "honeycomb_open"` – keine 1-Schicht-Haut mehr, die Öffnungen gehen durch; weniger Material (Bodenplatte 49,4 → 46,7 cm³, Rückwand Kasten 59,4 → 57,8 cm³, Schubladen-Wände je ca. 0,8–1,1 cm³ leichter). **Einheitliche Drucklage:** Ohne Haut werden die Teile nicht mehr gewendet – alle Wände liegen mit den Zapfen nach oben und den Taschen an der Unterkante nach unten (wie im Zusammenbau), die Nuten der Platten und des Schubladen-Bodens zeigen nach oben (vorher waren Bodenplatten, Schubladen-Boden und -Seitenwände sowie die Netzteil-Wände links und rechts gewendet, damit die Haut auf dem Druckbett liegt – das geschieht nur noch bei `honeycomb_skin`). Gesamtvolumen 743,1 → 730,4 cm³. Tests `holder_cable` (Kanal längs, Standard- und Tablet-Fin) und `holder_pad` (Ring im Sattel/Blatt verankert, 90 mm³) angepasst, `devices` prüft den Tablet-Abstand. Stückzahl, Druckplatten und STL-Dateien unverändert (26 Teile, 10 Platten, 16 STL-Dateien). |
| v5.1 | **Kabelhalter liegen längs auf dem Fin:** Der mitgedruckte Kabelhalter jedes Fins ist neu konstruiert. Statt eines aufrechten Arms auf der Fin-Oberkante mit einem senkrechten Ring außerhalb der Stirnseite liegt jetzt ein flacher C-förmiger Ring längs auf der Fin-Rückseite (der Seite zum Gerät) am rechten Fin-Ende: Kanal parallel zur Fin-Länge (12 mm lang, Innendurchmesser 4,6 mm bei 1,2 mm Wand), Öffnung 4,2 mm nach hinten. Das USB-Kabel wird von hinten eingelegt, kommt von rechts aus dem Netzteil-Fach und fällt vor dem Fin zum USB-Port herab. Der Ring ragt 4,3 mm aus dem Blatt und 3 mm über die Fin-Stirnseite; ein massives Polster füllt die Waben unter dem Ring, unter dem Kanal bleiben 1,4 mm. Alle Fins tragen den Halter an gleicher Stelle (kein tiefer sitzender Halter mehr am hohen Fin hinter dem Tablet-Fach); der Halter beginnt 1 mm rechts neben den Smartphones und Powerbanks, das Tablet hält dort rund 3 mm Abstand. Der Halter liegt beim Druck flach auf dem Blatt (Öffnung nach oben) und braucht keine Stützen. Fin 17,9 → 17,6 cm³ (169 × 43 × 10 mm statt 172 × 42,9 × 10 mm), Fin hinten 27,7 cm³ (169 × 83 × 10 mm statt 172 × 82,9 × 10 mm); Gesamtvolumen 744,8 → 743,1 cm³. Neuer Test `holder_pad` (Verankerung des Rings im Blatt), `holder_cable` prüft den Kanal in Längsrichtung. Stückzahl, Druckplatten und STL-Dateien unverändert (26 Teile, 10 Platten, 16 STL-Dateien). |
| v5.0 | **Parametrisch für MakerWorld:** `organizer.scad` folgt den Regeln des MakerWorld „Parametric Model Maker“ (Customizer-Abschnitte mit Beschriftung, Auswahllisten und Wertebereichen, Teil-Auswahl für den STL-Download, Zusammenbau als Vorschau). Neue Parameter: `n_slots` + `slot_1`…`slot_8` (Fächer mit Gerätetyp), `drawer_h`, `psu_h_inner`, `n_usb`, `with_c7`, `wall_style` (massiv / Waben mit Haut / Waben offen, ersetzt `hex_cut`), `with_stop` (Auszugssperre getrennt von den Rollen), `with_holder`, `holder_d`, `base_w`, `base_d`. Hoher Fin mit tieferem Halter jetzt hinter jedem Tablet-Fach; Plausibilitätsprüfungen (`assert`) und Stückliste in der Konsole. Die Standardwerte erzeugen das Modell v4.5 unverändert (26 Teile, 744,8 cm³, 10 Platten). **Rechte Seitenwände als eigene Druckteile:** Die rechten Seitenwände des Schubladen-Kastens und der Schublade sind im Zusammenbau Spiegelbilder der linken (Zapfen, Anschlagblock, Schiene bzw. Gabeln liegen nicht symmetrisch zur Wandmitte) – ein nur gedrehtes zweites Exemplar des linken Teils würde nicht in die Taschen der Platte passen. Deshalb gibt es je ein linkes und ein rechtes Teil (`wall_side`/`wall_side_r`, `drawer_side`/`drawer_side_r`, gleiche Drucklage, Haut innen); Platte 3 und 5 enthalten jeweils das rechte Spiegelbild statt einer zweiten linken Wand (16 STL-Dateien). **Waben-Haut auf dem Druckbett:** Die Teile ohne Aufbau auf der Innenfläche (Bodenplatten, Schubladen-Boden, Schubladen-Seitenwände, Netzteil-Wände links/rechts) werden zum Drucken gewendet, sodass die Haut die erste Schicht auf dem Druckbett ist; Zusammenbau, Maße und Volumina bleiben unverändert (nur die Drucklage dieser Teile ändert sich). Prüfskripte laden das Modell per `include` und testen Varianten (`run_tests.ps1 -Variant`); geprüft sind 2–8 Fächer mit Tablet-Fach an beliebiger Stelle, zwei Schubladen-Ebenen, andere Schubladen- und Netzteil-Höhen, ohne Rollen/Sperre/Halter, massiv und offene Waben sowie eine breitere Box. **Gesamtprojekt als Druckprofil:** `make_3mf.ps1` erzeugt zusätzlich `plates/smartphone-organizer_v6.0.3mf` – alle Platten in einer Bambu-Studio-Projektdatei mit hinterlegten Profil-IDs (P1S 0.4, 0.20 mm Standard, PLA Basic). In Bambu Studio öffnen, alle Platten slicen, speichern, bei MakerWorld als Druckprofil hochladen. Jede Plattendatei trägt jetzt ebenfalls diese Druckereinstellungen (sonst lädt Bambu Studio nur die Geometrie); Platten-Namen enthalten keine für Bambu Studio unzulässigen Zeichen mehr (`/` durch „Teil 1/2“ ersetzt). |
| v4.5 | **Kabelhalter an den Fins:** Jeder Fin trägt rechts oben einen mitgedruckten Kabelhalter (Arm auf der Fin-Oberkante, C-förmiger Ring außerhalb der Fin-Stirnseite, Öffnung nach rechts, Innendurchmesser 4,6 mm, Öffnung 4,2 mm, 12 mm lang; `fin_holder_d` anpassbar). Das USB-Kabel läuft senkrecht durch den Ring bis zum Gerät. Beim hintersten Fin sitzt der Halter 22 mm tiefer, damit das Tablet frei aufliegt. Kein zusätzliches Teil (14 STL-Dateien, 26 Teile, 10 Platten); Gesamtvolumen 750,4 → 744,8 cm³. **Fin-Sitz korrigiert:** Die Fins standen bisher 3 mm zu hoch – die Füße ragten in die Fächer, die Geräte durchdrangen die Füße und die Fin-Oberkanten. Jetzt stecken die Füße (3 mm hoch) in den Schlitzen der Rack-Platte; der Schlitz ist 150 mm lang, sodass die Blatt-Enden je 8 mm auf der Platte aufliegen und der Fin nicht durch den durchgehenden Schlitz fallen kann. Neuer Test `devices` (Geräte gegen Fins inkl. Halter muss leer sein). |
| v4.4 | **Rollen, Schienen, Auszugssperre:** Die Schublade läuft auf vier losen Rollen (Ø 12 mm) in mitgedruckten Gabeln unter ihren Seitenwänden (Nabe im Gabelloch, Pilzkopf hält die Rolle), wird von Schienen auf den Innenflächen der Kasten-Seitenwände geführt und lässt sich nur 45 mm ausziehen (Fanglaschen am Boden gegen Anschlagblöcke an den Kastenwänden). Die Schublade steht 12 mm höher, die Blende ist 2 mm niedriger (94 mm) und hat 2 mm Luft über der Platte. Neues Teil „Rolle“ ×4 (14 STL-Dateien, 26 Teile); Platte 4 und 5 der Schublade dafür neu aufgeteilt. `with_rollers = false` liefert die gleitende Schublade von v4.3. |
| v4.3 | **Waben auch in der Schublade:** Boden, Seiten- und Rückwand haben jetzt die Hexagon-Waben wie alle anderen Teile (10 mm massiver Rand schützt Nut, Blendentasche und Ausklinkungen; Haut innen, also glatter Boden und glatte Innenflächen). Maße, Rundungen und Steckverbindungen unverändert. Gesamtvolumen 789,0 → 729,7 cm³. |
| v4.2 | **Rundung nur an Außenkanten:** Die sieben Wände sind jetzt komplett scharfkantig (vorher: alle Kanten über die Dicke gerundet, Ecken im Grundriss mit 4 mm) – ihre Ober- und Unterkanten stecken in Nut und Platte darüber, die Enden in den Ausklinkungen und liegen dort jetzt flächig an. Der Schubladen-Boden ist ebenfalls scharf, die Rückseite der Blende bleibt scharf (nur die Vorderseite ist gerundet), und von den Schubladen-Wänden ist nur die obere Kante gerundet. Platten, Rack-Platte mit Eckblöcken und Fins sind unverändert gerundet. Maße und Steckverbindungen unverändert. |
| v4.1 | **Plattenrand** (`rim_w = 3`): Jede Platte hat außen einen Rand voller Dicke, die Nut liegt darin – kein dünner Steg mehr an der Plattenkante, die Wände stehen beidseitig gehalten (Eckblöcke der Rack-Platte entsprechend größer, Fins und Schublade um 3 mm nach hinten versetzt). **Waben-Haut** (`hex_skin = 0.2`): Die Wabenöffnungen sind auf der Innenseite mit einer Schicht geschlossen (Platten und Wände oben, Blende hinten, Fins hinten) – das Muster bleibt von außen sichtbar, innen ist alles glatt. Kabel-Langlöcher gehen auch durch die Haut. **Kantenrundung** als 12-Eck mit flachen Facetten oben, unten und am Scheitel (exakte Maße, ebene Ober-/Unterseite) – behebt die falsche Warnung „Umgekehrte Flächen erkannt“ von Bambu Studio 2.9 (siehe unten). |
| v4.0 | **Stecksystem:** Jede Wand, jede Platte, jeder Fin und jedes Schubladen-Teil wird einzeln und flach gedruckt (3–16 mm hoch) und nur zusammengesteckt (Nut, Zapfen, Ausklinkungen, Fin-Schlitze) – kein Druck dauert länger als wenige Stunden (v3.3: einstückige Kästen mit über einem Tag Druckzeit). Grundfläche 210 × 145 mm (vorher 210 × 210), Fächer 20/20/20/20/20/25 mm (vorher 30/30/40), Netzteil-Ebene 43 mm (Innenhöhe 40 mm, vorher 50). Kabel-Löcher senkrecht in einer Reihe, Netzteil-Anschluss als C7-Stecker (18 × 22 mm statt Schuko 44 × 26), Wabenreihe auf der Kabel-Wand. Alle äußeren Kanten gerundet (Platten, Wände, Schubladen-Teile, Fins), Griff auf der Blende statt Griff-Mulde. Waben werden in 2D geschnitten (schneller Export). |
| v3.3 | Eckpfosten mit Stiften und passende Löcher verbinden alle Ebenen formschlüssig. Netzteil-Kasten geschlossen. (siehe `archive/`) |
| v3.2 | Jeder Kasten hat seinen eigenen Boden; Drucklage = Einbaulage. |
| v3 | „Flaches Rack“: flacher Stapel statt Treppen-Rack (v2). |
